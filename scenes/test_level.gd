extends Node3D

const ENEMY_SCENE: PackedScene = preload("res://scenes/enemy.tscn")

var enemies_to_spawn: int = 3

func spawn_enemy() -> void:
	var spawn_marker := $EnemySpawn as Marker3D
	var new_enemy := ENEMY_SCENE.instantiate() as Enemy
	new_enemy.position = spawn_marker.position
	add_child(new_enemy)
	var tower := $Tower as Tower
	tower.enemy = new_enemy
	enemies_to_spawn -=1

func _ready() -> void:
	spawn_enemy()
	$SpawnTimer.start()


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	pass


func _on_spawn_timer_timeout() -> void:
	spawn_enemy()
	if enemies_to_spawn == 0:
		$SpawnTimer.stop()
