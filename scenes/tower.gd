class_name Tower

extends Node3D

@export var attack_range: float = 4.0
@export var attack_interval : float = 0.6
@export var damage: int = 1
@export var upgrade_band: Node3D
var is_upgraded: bool = false
var enemy: Enemy
var cooldown_remaining: float = 0.0

func _process(delta: float) -> void:
	if cooldown_remaining > 0.0:
		cooldown_remaining -= delta
	
	if not is_instance_valid(enemy) or not _can_attack(enemy):
		enemy = _find_target()
		if enemy != null:
			print("Tower acquired target: ", enemy.name)
	if enemy != null and cooldown_remaining <= 0.0:
		enemy.take_damage(damage)
		cooldown_remaining = attack_interval

func _can_attack(candidate: Enemy) -> bool:
	if candidate.is_queued_for_deletion():
		return false
	
	return global_position.distance_to(candidate.global_position) <= attack_range

func _find_target() -> Enemy:
	for node in get_tree().get_nodes_in_group("enemies"):
		var candidate := node as Enemy
		if candidate != null and _can_attack(candidate):
			return candidate
	return null

func apply_upgrade() -> bool:
	if is_upgraded == true:
		return false
	damage += 1
	upgrade_band.show()
	is_upgraded = true
	return true
