class_name PlacementManager

extends Node3D

signal placement_requested(tower_scene: PackedScene, placement_position: Vector3)
signal preview_updated(world_position: Vector3, valid: bool, preview_visible: bool)

@onready var placement_preview: Node3D = $PlacementPreview
@onready var footprint_check: ShapeCast3D = $PlacementPreview/FootprintCheck
@onready var preview_model: MeshInstance3D = $PlacementPreview/Model
@onready var preview_material: StandardMaterial3D = preview_model.get_active_material(0) as StandardMaterial3D
@onready var range_indicator: MeshInstance3D = $PlacementPreview/RangeIndicator
@onready var ghost_material: ShaderMaterial = $PlacementPreview/GhostTower/Cube.material_override as ShaderMaterial
@onready var range_material: ShaderMaterial = range_indicator.get_active_material(0) as ShaderMaterial
@onready var button_anchor: Marker3D = $PlacementPreview/ButtonAnchor


var pending_click: Vector2
var has_pending_click: bool = false
var is_placement_valid: bool = false
var selected_tower_scene: PackedScene

@export_flags_3d_physics var ground_mask: int = 2

@export var camera: Camera3D
@export var ground_collider: CollisionShape3D

func _unhandled_input(event: InputEvent) -> void:
	if selected_tower_scene == null:
		return
	if event is InputEventMouseButton:
		if event.pressed and event.button_index == MOUSE_BUTTON_LEFT:
			pending_click = event.position
			has_pending_click = true
	elif event is InputEventMouseMotion:
		if Input.is_mouse_button_pressed(MOUSE_BUTTON_LEFT):
			pending_click = event.position
			has_pending_click = true

func _physics_process(_delta: float) -> void:
	if not has_pending_click:
		return
		
	# Calculate ray origin, direction and end
	var ray_origin: Vector3 = camera.project_ray_origin(pending_click)
	var ray_direction: Vector3 = camera.project_ray_normal(pending_click)
	var ray_end: Vector3 = ray_origin + ray_direction * 100.0
	
	# Access the physics world
	var space_state: PhysicsDirectSpaceState3D = get_world_3d().direct_space_state
	
	# Create the query
	var query: PhysicsRayQueryParameters3D = PhysicsRayQueryParameters3D.create(ray_origin, ray_end)
	query.collision_mask = ground_mask
	
	# Execute the query
	var hit: Dictionary = space_state.intersect_ray(query)
	
	# Update placement preview
	if not hit.is_empty():
		var ground_position: Vector3 = hit["position"]
		placement_preview.global_position = ground_position
		placement_preview.show()
		footprint_check.force_shapecast_update()
		is_placement_valid = not footprint_check.is_colliding() and _is_inside_ground(ground_position)
		
		if is_placement_valid:
			preview_material.albedo_color = Color.GREEN
			ghost_material.set_shader_parameter("ghost_color", Color.GREEN)
			range_material.set_shader_parameter("range_color", Color.GREEN)
		else:
			preview_material.albedo_color = Color.RED
			ghost_material.set_shader_parameter("ghost_color", Color.RED)
			range_material.set_shader_parameter("range_color", Color.RED)
		
		preview_updated.emit(button_anchor.global_position, is_placement_valid, true)
	else:
		is_placement_valid = false
		placement_preview.hide()
		preview_updated.emit(placement_preview.global_position, false, false)
	
	
	has_pending_click = false

func _is_inside_ground(ground_position: Vector3) -> bool:
	# Retrieve collision shapes
	var ground_box: BoxShape3D = ground_collider.shape as BoxShape3D
	var footprint_box : BoxShape3D = footprint_check.shape as BoxShape3D
	
	# Calculate placement boundaries
	var max_x: float = (ground_box.size.x - footprint_box.size.x) / 2.0
	var max_z: float = (ground_box.size.z - footprint_box.size.z) / 2.0
	
	# Validate the position
	var inside_x: bool = absf(ground_position.x) <= max_x
	var inside_z: bool = absf(ground_position.z) <= max_z
	
	return inside_x and inside_z

func begin_placement(tower_scene: PackedScene) -> void:
	selected_tower_scene = tower_scene
	is_placement_valid = false
	has_pending_click = false
	placement_preview.hide()
	preview_updated.emit(placement_preview.global_position, false, false)
	var tower := tower_scene.instantiate() as Tower
	var diameter: float = tower.attack_range * 2.0
	range_indicator.scale = Vector3(diameter, 1.0, diameter)
	tower.free()

func cancel_placement() -> void:
	selected_tower_scene = null
	is_placement_valid = false
	has_pending_click = false
	placement_preview.hide()
	preview_updated.emit(placement_preview.global_position, false, false)

func confirm_placement() -> void:
	if selected_tower_scene == null or not is_placement_valid or has_pending_click:
		return
	placement_requested.emit(
		selected_tower_scene,
		placement_preview.global_position
	)
	

func is_placing() -> bool:
	return selected_tower_scene != null

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
