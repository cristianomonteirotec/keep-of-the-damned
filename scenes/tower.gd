extends Node3D

@export var attack_range: float = 4.0
@export var enemy: Enemy

var was_in_range: bool = false
@export var attack_interval : float = 0.6
var cooldown_remaining: float = 0.0

func _process(delta: float) -> void:
	if not is_instance_valid(enemy):
		return
	
	if cooldown_remaining > 0.0:
		cooldown_remaining -= delta
	
	var distance: float = global_position.distance_to(enemy.global_position)
	var in_range: bool = distance <= attack_range
	
	if in_range != was_in_range:
		print("Enemy in range: ", in_range)
		was_in_range = in_range
	
	if in_range and cooldown_remaining <= 0.0:
		enemy.take_damage(1)
		cooldown_remaining = attack_interval
	
	if enemy == null:
		return
