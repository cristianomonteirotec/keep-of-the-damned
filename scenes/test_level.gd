extends Node3D

const ENEMY_SCENE: PackedScene = preload("res://scenes/enemy.tscn")

var enemies_to_spawn: int = 3
var active_enemies: int = 0

func spawn_enemy() -> void:
	var spawn_marker := $EnemySpawn as Marker3D
	var new_enemy := ENEMY_SCENE.instantiate() as Enemy
	new_enemy.position = spawn_marker.position
	active_enemies += 1
	new_enemy.tree_exited.connect(_on_enemy_exited)
	add_child(new_enemy)
	var tower := $Tower as Tower
	tower.enemy = new_enemy
	enemies_to_spawn -=1
	_print_wave_status("Enemy spawned")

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

func _on_enemy_exited() -> void:
	active_enemies -= 1
	_print_wave_status("Enemy left the field")
	if enemies_to_spawn == 0 and active_enemies == 0:
		print("Wave complete!")

func _print_wave_status(event: String) -> void:
	print(event, " | Left to spawn: ", enemies_to_spawn, " | Active ", active_enemies)
