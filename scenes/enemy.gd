extends Node3D

var speed: float = 2.0
var target_x: float = 7.0

func _process(delta: float) -> void:
	position.x = move_toward(position.x, target_x, speed * delta)
