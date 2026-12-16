class_name Enemy

extends Node3D

signal reached_gate
signal killed

var speed: float = 2.0
var target_x: float = 7.0
@export var health: int = 3

func _process(delta: float) -> void:
	position.x = move_toward(position.x, target_x, speed * delta)
	if is_equal_approx(position.x, target_x) and not is_queued_for_deletion():
		print("Enemy escaped")
		queue_free()
		reached_gate.emit()

func take_damage(amount: int) -> void:
	health = health - amount
	print("Enemy HP: ", health)
	if health <= 0:
		queue_free()
		killed.emit()

func _ready() -> void:
	add_to_group("enemies")
