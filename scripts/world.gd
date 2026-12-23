extends Node3D

const PLAYER_SCRIPT = preload("res://scripts/player.gd")

func _ready() -> void:
    _make_environment()
    _make_city()
    _make_player()
    _make_hud()

func _make_environment() -> void:
    var world_env := WorldEnvironment.new()
    var env := Environment.new()
    env.background_mode = Environment.BG_SKY
    env.sky = Sky.new()
    env.ambient_light_source = Environment.AMBIENT_SOURCE_COLOR
    env.ambient_light_color = Color(0.62, 0.72, 0.88)
    env.ambient_light_energy = 0.8
    world_env.environment = env
    add_child(world_env)

    var sun := DirectionalLight3D.new()
    sun.rotation_degrees = Vector3(-52, -28, 0)
    sun.light_energy = 1.25
    add_child(sun)

    var ground := StaticBody3D.new()
    ground.name = "Ground"
    var mesh := MeshInstance3D.new()
    var plane := PlaneMesh.new()
    plane.size = Vector2(180, 180)
    mesh.mesh = plane
    var mat := StandardMaterial3D.new()
    mat.albedo_color = Color(0.22, 0.29, 0.25)
    mesh.material_override = mat
    ground.add_child(mesh)
    var shape := CollisionShape3D.new()
    var box := BoxShape3D.new()
    box.size = Vector3(180, 0.2, 180)
    shape.shape = box
    shape.position.y = -0.1
    ground.add_child(shape)
    add_child(ground)

func _make_city() -> void:
    # Simple placeholder buildings; replace with designed city assets later.
    var positions := [
        Vector3(-13, 0, -15), Vector3(12, 0, -18), Vector3(-18, 0, 12),
        Vector3(18, 0, 13), Vector3(0, 0, -28), Vector3(30, 0, -4),
        Vector3(-32, 0, -5), Vector3(4, 0, 28)
    ]
    for i in positions.size():
        var body := StaticBody3D.new()
        body.name = "Building_%02d" % i
        body.position = positions[i] + Vector3(0, 0, 0)
        var width := 8.0 if i % 2 == 0 else 10.0
        var height := 7.0 + float((i * 7) % 12)
        var depth := 8.0
        var mesh := MeshInstance3D.new()
        var box_mesh := BoxMesh.new()
        box_mesh.size = Vector3(width, height, depth)
        mesh.mesh = box_mesh
        mesh.position.y = height / 2.0
        var material := StandardMaterial3D.new()
        material.albedo_color = [Color("#9b8878"), Color("#687b88"), Color("#b6a58c"), Color("#737b67")][i % 4]
        mesh.material_override = material
        body.add_child(mesh)
        var collision := CollisionShape3D.new()
        var box_shape := BoxShape3D.new()
        box_shape.size = Vector3(width, height, depth)
        collision.shape = box_shape
        collision.position.y = height / 2.0
        body.add_child(collision)
        add_child(body)

    # A simple road strip through the starter area.
    var road := MeshInstance3D.new()
    var road_mesh := BoxMesh.new()
    road_mesh.size = Vector3(12, 0.08, 100)
    road.mesh = road_mesh
    road.position = Vector3(0, 0.03, 0)
    var road_mat := StandardMaterial3D.new()
    road_mat.albedo_color = Color("#30343a")
    road.material_override = road_mat
    add_child(road)

func _make_player() -> void:
    var player := CharacterBody3D.new()
    player.name = "Player"
    player.set_script(PLAYER_SCRIPT)
    player.position = Vector3(0, 1.2, 4)
    add_child(player)

func _make_hud() -> void:
    var layer := CanvasLayer.new()
    var label := Label.new()
    label.text = "HMT ROB  |  ROLEPLAY PROTOTYPE\nWASD: Move   SHIFT: Sprint   SPACE: Jump   Mouse: Look   ESC: Release cursor"
    label.position = Vector2(18, 18)
    label.add_theme_font_size_override("font_size", 18)
    label.add_theme_color_override("font_color", Color.WHITE)
    layer.add_child(label)
    add_child(layer)
