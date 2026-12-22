class_name TowerSelectionManager
extends Node3D

@export var camera: Camera3D
@export var placement_manager: PlacementManager
@export_flags_3d_physics var selection_mask: int = 8

var selected_tower: Tower


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
