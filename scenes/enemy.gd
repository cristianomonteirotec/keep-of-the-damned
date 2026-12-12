extends Node3D

class_name Enemy

var speed: float = 2.0
var target_x: float = 7.0
var health: int = 3

func _process(delta: float) -> void:
	position.x = move_toward(position.x, target_x, speed * delta)

func take_damage(amount: int) -> void:
	health = health - amount
	print("Enemy HP: ", health)
	if health <= 0:
		queue_free()
