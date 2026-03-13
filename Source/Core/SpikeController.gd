extends Node3D

const SAVE_PATH := "user://phase1_spike_save.json"
const CELL_SIZE := 2.0
const GRID_RADIUS := 12
const MIN_ZOOM := 8.0
const MAX_ZOOM := 28.0
const PAN_SPEED := 12.0
const TICK_INTERVAL := 1.0
const SMOKE_TEST_ARG := "--smoke-test"

var building_defs: Array[Dictionary] = []
var building_defs_by_id: Dictionary = {}
var selected_index: int = 0
var placements: Dictionary = {}
var selected_key: String = ""
var hovered_cell: Vector2i = Vector2i.ZERO
var hover_valid: bool = false
var current_tick: int = 0
var resource_stock: int = 20
var tick_accumulator: float = 0.0
var last_tick_ms: float = 0.0
var last_status: String = "Ready"
var camera_focus: Vector3 = Vector3.ZERO
var camera_zoom: float = 16.0
var smoke_test_enabled: bool = false

var camera: Camera3D
var buildings_root: Node3D
var cursor: MeshInstance3D
var hud_label: Label
var status_label: Label
var building_selector: OptionButton

func _ready() -> void:
    _ensure_input_actions()
    smoke_test_enabled = OS.get_cmdline_user_args().has(SMOKE_TEST_ARG)
    _load_building_defs()
    _build_world()
    _build_hud()
    _select_building_index(selected_index)
    _update_camera()
    _refresh_hud()
    if smoke_test_enabled:
        call_deferred("_run_smoke_test")

func _process(delta: float) -> void:
    _handle_camera_input(delta)
    _update_hovered_cell()
    _update_cursor()

    tick_accumulator += delta
    while tick_accumulator >= TICK_INTERVAL:
        tick_accumulator -= TICK_INTERVAL
        var tick_start: int = Time.get_ticks_usec()
        _advance_tick()
        last_tick_ms = float(Time.get_ticks_usec() - tick_start) / 1000.0

    _update_camera()
    _refresh_hud()

func _unhandled_input(event: InputEvent) -> void:
    if event.is_action_pressed("zoom_in"):
        _adjust_zoom(-1.5, "Zoomed in")
    elif event.is_action_pressed("zoom_out"):
        _adjust_zoom(1.5, "Zoomed out")
    elif event.is_action_pressed("primary_action"):
        _place_or_select_hovered()
    elif event.is_action_pressed("secondary_action"):
        _select_hovered()
    elif event.is_action_pressed("build_slot_1"):
        _select_building_index(0)
    elif event.is_action_pressed("build_slot_2"):
        _select_building_index(1)
    elif event.is_action_pressed("build_slot_3"):
        _select_building_index(2)
    elif event.is_action_pressed("save_game"):
        _save_state()
    elif event.is_action_pressed("load_game"):
        _load_state()
    elif event.is_action_pressed("delete_selected"):
        _delete_selected()

func _ensure_input_actions() -> void:
    _ensure_key_action("camera_left", KEY_A)
    _ensure_key_action("camera_right", KEY_D)
    _ensure_key_action("camera_up", KEY_W)
    _ensure_key_action("camera_down", KEY_S)
    _ensure_key_action("build_slot_1", KEY_1)
    _ensure_key_action("build_slot_2", KEY_2)
    _ensure_key_action("build_slot_3", KEY_3)
    _ensure_key_action("save_game", KEY_F5)
    _ensure_key_action("load_game", KEY_F9)
    _ensure_key_action("delete_selected", KEY_DELETE)
    _ensure_mouse_action("zoom_in", MOUSE_BUTTON_WHEEL_UP)
    _ensure_mouse_action("zoom_out", MOUSE_BUTTON_WHEEL_DOWN)
    _ensure_mouse_action("primary_action", MOUSE_BUTTON_LEFT)
    _ensure_mouse_action("secondary_action", MOUSE_BUTTON_RIGHT)

func _ensure_key_action(action_name: String, keycode: Key) -> void:
    if not InputMap.has_action(action_name):
        InputMap.add_action(action_name)
    if not InputMap.action_has_event(action_name, _build_key_event(keycode)):
        InputMap.action_add_event(action_name, _build_key_event(keycode))

func _ensure_mouse_action(action_name: String, button_index: MouseButton) -> void:
    if not InputMap.has_action(action_name):
        InputMap.add_action(action_name)
    if not InputMap.action_has_event(action_name, _build_mouse_event(button_index)):
        InputMap.action_add_event(action_name, _build_mouse_event(button_index))

func _build_key_event(keycode: Key) -> InputEventKey:
    var event := InputEventKey.new()
    event.physical_keycode = keycode
    return event

func _build_mouse_event(button_index: MouseButton) -> InputEventMouseButton:
    var event := InputEventMouseButton.new()
    event.button_index = button_index
    return event

func _load_building_defs() -> void:
    building_defs.clear()
    building_defs_by_id.clear()

    var file: FileAccess = FileAccess.open("res://Config/spike_buildings.json", FileAccess.READ)
    if file == null:
        push_error("Missing spike_buildings.json")
        return

    var parsed = JSON.parse_string(file.get_as_text())
    if typeof(parsed) != TYPE_DICTIONARY or not parsed.has("buildings"):
        push_error("Invalid spike_buildings.json")
        return

    var loaded_defs: Array = parsed.get("buildings", [])
    for definition_value in loaded_defs:
        if typeof(definition_value) != TYPE_DICTIONARY:
            continue
        var definition: Dictionary = definition_value
        var definition_id: String = str(definition.get("id", ""))
        if definition_id == "":
            continue
        building_defs.append(definition)
        building_defs_by_id[definition_id] = definition

func _build_world() -> void:
    var env := WorldEnvironment.new()
    var environment := Environment.new()
    environment.background_mode = Environment.BG_COLOR
    environment.background_color = Color(0.62, 0.75, 0.88)
    env.environment = environment
    add_child(env)

    var light := DirectionalLight3D.new()
    light.rotation_degrees = Vector3(-52.0, -35.0, 0.0)
    light.light_energy = 1.2
    add_child(light)

    buildings_root = Node3D.new()
    buildings_root.name = "Buildings"
    add_child(buildings_root)

    var ground_mesh := MeshInstance3D.new()
    ground_mesh.name = "Ground"
    var plane := PlaneMesh.new()
    plane.size = Vector2(GRID_RADIUS * CELL_SIZE * 2.4, GRID_RADIUS * CELL_SIZE * 2.4)
    ground_mesh.mesh = plane
    var ground_material := StandardMaterial3D.new()
    ground_material.albedo_color = Color(0.24, 0.34, 0.24)
    ground_material.roughness = 1.0
    ground_mesh.material_override = ground_material
    add_child(ground_mesh)

    cursor = MeshInstance3D.new()
    cursor.name = "Cursor"
    var cursor_mesh := BoxMesh.new()
    cursor_mesh.size = Vector3(CELL_SIZE * 0.95, 0.05, CELL_SIZE * 0.95)
    cursor.mesh = cursor_mesh
    var cursor_material := StandardMaterial3D.new()
    cursor_material.albedo_color = Color(1.0, 0.85, 0.2, 0.45)
    cursor_material.transparency = BaseMaterial3D.TRANSPARENCY_ALPHA
    cursor_material.shading_mode = BaseMaterial3D.SHADING_MODE_UNSHADED
    cursor.material_override = cursor_material
    cursor.visible = false
    add_child(cursor)

    camera = Camera3D.new()
    camera.name = "GameplayCamera"
    camera.current = true
    add_child(camera)

func _build_hud() -> void:
    var layer := CanvasLayer.new()
    add_child(layer)

    var panel := PanelContainer.new()
    panel.position = Vector2(16, 16)
    panel.custom_minimum_size = Vector2(420, 230)
    layer.add_child(panel)

    var margin := MarginContainer.new()
    margin.add_theme_constant_override("margin_left", 12)
    margin.add_theme_constant_override("margin_top", 12)
    margin.add_theme_constant_override("margin_right", 12)
    margin.add_theme_constant_override("margin_bottom", 12)
    panel.add_child(margin)

    var column := VBoxContainer.new()
    column.add_theme_constant_override("separation", 8)
    margin.add_child(column)

    var title := Label.new()
    title.text = "Phase 1 Godot Spike"
    column.add_child(title)

    building_selector = OptionButton.new()
    for definition in building_defs:
        building_selector.add_item(str(definition.get("name", definition.get("id", "Unknown"))))
    building_selector.item_selected.connect(_on_building_selected)
    column.add_child(building_selector)

    var button_row := HBoxContainer.new()
    button_row.add_theme_constant_override("separation", 8)
    column.add_child(button_row)

    var save_button := Button.new()
    save_button.text = "Save (F5)"
    save_button.pressed.connect(_save_state)
    button_row.add_child(save_button)

    var load_button := Button.new()
    load_button.text = "Load (F9)"
    load_button.pressed.connect(_load_state)
    button_row.add_child(load_button)

    var delete_button := Button.new()
    delete_button.text = "Delete Selected"
    delete_button.pressed.connect(_delete_selected)
    button_row.add_child(delete_button)

    hud_label = Label.new()
    hud_label.text = "Loading..."
    column.add_child(hud_label)

    status_label = Label.new()
    status_label.text = last_status
    status_label.modulate = Color(0.95, 0.85, 0.4)
    column.add_child(status_label)

    var help_label := Label.new()
    help_label.text = "WASD pan | Mouse wheel zoom | Left click place/select | Right click select | 1-3 choose building"
    help_label.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
    column.add_child(help_label)

func _handle_camera_input(delta: float) -> void:
    var move := Vector2.ZERO
    if Input.is_action_pressed("camera_left"):
        move.x -= 1.0
    if Input.is_action_pressed("camera_right"):
        move.x += 1.0
    if Input.is_action_pressed("camera_up"):
        move.y -= 1.0
    if Input.is_action_pressed("camera_down"):
        move.y += 1.0
    _pan_camera_by(move, delta)

func _pan_camera_by(move: Vector2, delta: float) -> void:
    if move.length() <= 0.0:
        return
    var normalized := move.normalized()
    camera_focus.x = clampf(camera_focus.x + normalized.x * PAN_SPEED * delta, -GRID_RADIUS * CELL_SIZE, GRID_RADIUS * CELL_SIZE)
    camera_focus.z = clampf(camera_focus.z + normalized.y * PAN_SPEED * delta, -GRID_RADIUS * CELL_SIZE, GRID_RADIUS * CELL_SIZE)

func _adjust_zoom(delta_zoom: float, status_message: String) -> void:
    var previous_zoom := camera_zoom
    camera_zoom = clampf(camera_zoom + delta_zoom, MIN_ZOOM, MAX_ZOOM)
    if not is_equal_approx(previous_zoom, camera_zoom):
        _set_status(status_message)

func _update_camera() -> void:
    camera.position = camera_focus + Vector3(camera_zoom * 0.82, camera_zoom, camera_zoom * 0.82)
    camera.look_at(camera_focus, Vector3.UP)

func _update_hovered_cell() -> void:
    var mouse_pos := get_viewport().get_mouse_position()
    var ray_origin := camera.project_ray_origin(mouse_pos)
    var ray_direction := camera.project_ray_normal(mouse_pos)
    var plane := Plane(Vector3.UP, 0.0)
    var hit = plane.intersects_ray(ray_origin, ray_direction)
    hover_valid = hit != null
    if hover_valid:
        hovered_cell = _world_to_cell(hit)

func _update_cursor() -> void:
    cursor.visible = hover_valid
    if not hover_valid:
        return
    cursor.position = _cell_to_world(hovered_cell) + Vector3(0.03, 0.04, 0.03)

func _world_to_cell(world_point: Vector3) -> Vector2i:
    var grid_x := int(round(world_point.x / CELL_SIZE))
    var grid_y := int(round(world_point.z / CELL_SIZE))
    return Vector2i(
        clampi(grid_x, -GRID_RADIUS, GRID_RADIUS),
        clampi(grid_y, -GRID_RADIUS, GRID_RADIUS)
    )

func _cell_to_world(cell: Vector2i) -> Vector3:
    return Vector3(cell.x * CELL_SIZE, 0.55, cell.y * CELL_SIZE)

func _cell_key(cell: Vector2i) -> String:
    return "%s,%s" % [cell.x, cell.y]

func _selected_definition() -> Dictionary:
    if building_defs.is_empty():
        return {}
    return building_defs[selected_index]

func _place_or_select_hovered() -> void:
    if not hover_valid:
        return

    var key := _cell_key(hovered_cell)
    if placements.has(key):
        _select_key(key)
        _set_status("Selected existing %s at %s" % [placements[key]["id"], key])
        return

    var definition := _selected_definition()
    if definition.is_empty():
        return

    _spawn_building(definition, hovered_cell)
    _set_status("Placed %s at %s" % [definition["id"], key])

func _select_hovered() -> void:
    if not hover_valid:
        return
    var key := _cell_key(hovered_cell)
    if placements.has(key):
        _select_key(key)
        _set_status("Selected %s" % [placements[key]["id"]])
    else:
        _select_key("")
        _set_status("No building on hovered tile")

func _select_key(key: String) -> void:
    if selected_key != "" and placements.has(selected_key):
        var previous_placement: Dictionary = placements[selected_key]
        var previous_node: Node3D = previous_placement["node"]
        previous_node.scale = Vector3.ONE

    selected_key = key

    if selected_key != "" and placements.has(selected_key):
        var selected_placement: Dictionary = placements[selected_key]
        var node: Node3D = selected_placement["node"]
        node.scale = Vector3(1.12, 1.12, 1.12)

func _delete_selected() -> void:
    if selected_key == "" or not placements.has(selected_key):
        _set_status("Nothing selected to delete")
        return

    var placement: Dictionary = placements[selected_key]
    var node: Node3D = placement["node"]
    node.queue_free()
    placements.erase(selected_key)
    _set_status("Deleted building at %s" % [selected_key])
    selected_key = ""

func _clear_placements() -> void:
    for placement in placements.values():
        var placement_data: Dictionary = placement
        var node_value = placement_data.get("node")
        if node_value is Node3D:
            var node: Node3D = node_value
            node.queue_free()
    placements.clear()
    selected_key = ""

func _spawn_building(definition: Dictionary, cell: Vector2i) -> void:
    var key := _cell_key(cell)
    var root := Node3D.new()
    root.name = "%s_%s_%s" % [definition["id"], cell.x, cell.y]
    root.position = _cell_to_world(cell)

    var mesh_instance := MeshInstance3D.new()
    var box := BoxMesh.new()
    box.size = Vector3(CELL_SIZE * 0.78, 1.1 + (float(definition.get("housing", 0)) * 0.08), CELL_SIZE * 0.78)
    mesh_instance.mesh = box
    var material := StandardMaterial3D.new()
    material.albedo_color = Color.from_string(str(definition.get("color", "#ffffff")), Color.WHITE)
    mesh_instance.material_override = material
    root.add_child(mesh_instance)

    buildings_root.add_child(root)
    placements[key] = {
        "id": str(definition.get("id", "unknown")),
        "cell": cell,
        "node": root
    }
    _select_key(key)

func _advance_tick() -> void:
    current_tick += 1
    var total_production := 0
    var total_upkeep := 0
    for placement in placements.values():
        var placement_data: Dictionary = placement
        var definition: Dictionary = building_defs_by_id.get(str(placement_data.get("id", "")), {})
        total_production += int(definition.get("production", 0))
        total_upkeep += int(definition.get("upkeep", 1))

    resource_stock += total_production - total_upkeep
    _set_status("Tick %d processed: %+d net stock" % [current_tick, total_production - total_upkeep])

func _save_state() -> void:
    var save_data := {
        "tick": current_tick,
        "resource_stock": resource_stock,
        "selected_building": str(_selected_definition().get("id", "")),
        "camera_focus": [camera_focus.x, camera_focus.y, camera_focus.z],
        "camera_zoom": camera_zoom,
        "placements": []
    }

    for placement in placements.values():
        var placement_data: Dictionary = placement
        save_data["placements"].append({
            "id": str(placement_data.get("id", "")),
            "cell": [placement_data["cell"].x, placement_data["cell"].y]
        })

    var file: FileAccess = FileAccess.open(SAVE_PATH, FileAccess.WRITE)
    if file == null:
        _set_status("Save failed")
        return

    file.store_string(JSON.stringify(save_data, "\t"))
    _set_status("Saved spike state to %s" % [SAVE_PATH])

func _load_state() -> void:
    if not FileAccess.file_exists(SAVE_PATH):
        _set_status("No save found yet")
        return

    var file: FileAccess = FileAccess.open(SAVE_PATH, FileAccess.READ)
    if file == null:
        _set_status("Load failed")
        return

    var parsed = JSON.parse_string(file.get_as_text())
    if typeof(parsed) != TYPE_DICTIONARY:
        _set_status("Save data invalid")
        return

    _clear_placements()

    current_tick = int(parsed.get("tick", 0))
    resource_stock = int(parsed.get("resource_stock", 20))
    camera_zoom = float(parsed.get("camera_zoom", 16.0))

    var focus_data = parsed.get("camera_focus", [0.0, 0.0, 0.0])
    if focus_data.size() == 3:
        camera_focus = Vector3(float(focus_data[0]), float(focus_data[1]), float(focus_data[2]))

    var selected_id := str(parsed.get("selected_building", ""))
    var selected_id_index := 0
    for i in range(building_defs.size()):
        if str(building_defs[i].get("id", "")) == selected_id:
            selected_id_index = i
            break
    _select_building_index(selected_id_index)

    for placement_data_value in parsed.get("placements", []):
        if typeof(placement_data_value) != TYPE_DICTIONARY:
            continue
        var placement_data: Dictionary = placement_data_value
        var definition_id := str(placement_data.get("id", ""))
        var cell_data = placement_data.get("cell", [0, 0])
        if building_defs_by_id.has(definition_id) and cell_data.size() == 2:
            _spawn_building(building_defs_by_id[definition_id], Vector2i(int(cell_data[0]), int(cell_data[1])))

    _select_key("")
    _set_status("Loaded spike state from %s" % [SAVE_PATH])

func _select_building_index(index: int) -> void:
    if building_defs.is_empty():
        return
    selected_index = clampi(index, 0, building_defs.size() - 1)
    if is_instance_valid(building_selector) and building_selector.item_count > selected_index:
        building_selector.select(selected_index)
    _set_status("Active placement: %s" % [str(_selected_definition().get("name", "Unknown"))])

func _refresh_hud() -> void:
    if not is_instance_valid(hud_label):
        return

    var total_housing := 0
    var total_production := 0
    for placement in placements.values():
        var placement_data: Dictionary = placement
        var definition: Dictionary = building_defs_by_id.get(str(placement_data.get("id", "")), {})
        total_housing += int(definition.get("housing", 0))
        total_production += int(definition.get("production", 0))

    var hovered_text := _cell_key(hovered_cell) if hover_valid else "n/a"
    var selected_text := selected_key if selected_key != "" else "none"
    var active_name: String = str(_selected_definition().get("name", "Unknown"))
    hud_label.text = "Engine: Godot 4.6.1\nTick: %d\nStock: %d\nBuildings: %d\nHousing: %d\nProduction/tick: %d\nHover cell: %s\nSelected cell: %s\nActive build: %s\nFPS: %d\nLast tick ms: %.3f\nSave path: %s" % [
        current_tick,
        resource_stock,
        placements.size(),
        total_housing,
        total_production,
        hovered_text,
        selected_text,
        active_name,
        Engine.get_frames_per_second(),
        last_tick_ms,
        SAVE_PATH
    ]
    status_label.text = last_status

func _on_building_selected(index: int) -> void:
    _select_building_index(index)

func _set_status(message: String) -> void:
    last_status = message
    if is_instance_valid(status_label):
        status_label.text = message

func _run_smoke_test() -> void:
    var failures: Array[String] = []

    if building_defs.is_empty():
        failures.append("No building data definitions loaded")

    var initial_focus := camera_focus
    _pan_camera_by(Vector2(1.0, -0.5), 0.75)
    _adjust_zoom(-4.0, "Smoke test zoom in")
    _adjust_zoom(2.0, "Smoke test zoom out")
    _update_camera()
    if camera_focus.distance_to(initial_focus) <= 0.01:
        failures.append("Camera pan did not change focus")
    if is_equal_approx(camera_zoom, 16.0):
        failures.append("Camera zoom did not change")

    hover_valid = true
    hovered_cell = Vector2i(1, 1)
    _select_building_index(0)
    _place_or_select_hovered()
    _select_hovered()
    if selected_key != _cell_key(Vector2i(1, 1)):
        failures.append("Primary placement/selection failed")

    if building_defs.size() > 1:
        _select_building_index(1)
    hovered_cell = Vector2i(-2, 0)
    _place_or_select_hovered()
    if placements.size() < 2:
        failures.append("Multiple logical-grid placements failed")

    var previous_tick := current_tick
    var tick_start: int = Time.get_ticks_usec()
    _advance_tick()
    last_tick_ms = float(Time.get_ticks_usec() - tick_start) / 1000.0
    if current_tick != previous_tick + 1:
        failures.append("Simulation tick did not advance")

    var saved_stock := resource_stock
    var saved_focus := camera_focus
    var saved_zoom := camera_zoom
    var saved_count := placements.size()
    _save_state()
    if not FileAccess.file_exists(SAVE_PATH):
        failures.append("Save file was not created")

    resource_stock = -999
    camera_focus = Vector3.ZERO
    camera_zoom = MAX_ZOOM
    _clear_placements()
    _load_state()
    _update_camera()

    if resource_stock != saved_stock:
        failures.append("Load did not restore resource stock")
    if placements.size() != saved_count:
        failures.append("Load did not restore placements")
    if camera_focus.distance_to(saved_focus) > 0.01:
        failures.append("Load did not restore camera focus")
    if not is_equal_approx(camera_zoom, saved_zoom):
        failures.append("Load did not restore camera zoom")
    if hud_label == null or not hud_label.text.contains("Last tick ms"):
        failures.append("HUD missing profiling/debug text")

    _refresh_hud()

    if failures.is_empty():
        print("SMOKE_TEST: PASS")
        print("SMOKE_TEST_DETAILS: placements=%d tick=%d stock=%d zoom=%.2f" % [placements.size(), current_tick, resource_stock, camera_zoom])
        get_tree().quit(0)
        return

    for failure in failures:
        push_error("SMOKE_TEST_FAIL: %s" % failure)
    print("SMOKE_TEST: FAIL")
    get_tree().quit(1)
