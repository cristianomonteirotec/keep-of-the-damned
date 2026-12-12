extends Node3D

@export var attack_range: float = 4.0
@export var enemy: Enemy

var was_in_range: bool = false

func _process(_delta: float) -> void:
	
	var distance: float = global_position.distance_to(enemy.global_position)
	var in_range: bool = distance <= attack_range
	
	if in_range != was_in_range:
		print("Enemy in range: ", in_range)
		if in_range:
			enemy.take_damage(1)
		was_in_range = in_range
	
	if enemy == null:
		return
