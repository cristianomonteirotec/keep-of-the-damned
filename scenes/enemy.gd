class_name Enemy

extends Node3D

var speed: float = 2.0
var target_x: float = 7.0
var health: int = 3

func _process(delta: float) -> void:
	position.x = move_toward(position.x, target_x, speed * delta)
	if is_equal_approx(position.x, target_x):
		print("Enemy escaped")
		queue_free()

func take_damage(amount: int) -> void:
	health = health - amount
	print("Enemy HP: ", health)
	if health <= 0:
		queue_free()

func _ready() -> void:
	add_to_group("enemies")
