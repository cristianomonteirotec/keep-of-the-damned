extends Node3D

const ENEMY_SCENE: PackedScene = preload("res://scenes/enemy.tscn")
const TOTAL_WAVES: int = 3

var enemies_to_spawn: int = 0
var active_enemies: int = 0
var wave_number: int = 0

func spawn_enemy() -> void:
	var spawn_marker := $EnemySpawn as Marker3D
	var new_enemy := ENEMY_SCENE.instantiate() as Enemy
	new_enemy.position = spawn_marker.position
	active_enemies += 1
	new_enemy.tree_exited.connect(_on_enemy_exited)
	add_child(new_enemy)
	enemies_to_spawn -=1
	_print_wave_status("Enemy spawned")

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
		print("Wave ", wave_number, " complete!")
		if wave_number < TOTAL_WAVES:
			$HUD/StartWaveButton.text = "Start Wave " + str(wave_number + 1)
			$HUD/StartWaveButton.disabled = false
		else:
			$HUD/StartWaveButton.text = "Playtest complete!"
			print("All waves complete!")

func _print_wave_status(event: String) -> void:
	print(event, " | Left to spawn: ", enemies_to_spawn, " | Active ", active_enemies)


func _on_start_wave_button_pressed() -> void:
	$HUD/StartWaveButton.disabled = true
	wave_number += 1
	print("Wave ", wave_number, " started!")
	enemies_to_spawn = 3
	spawn_enemy()
	$SpawnTimer.start()
	
func _ready() -> void:
	if OS.has_feature("android"):
		var start_button := $HUD/StartWaveButton as Button
		start_button.custom_minimum_size = Vector2(240, 72)
		start_button.add_theme_font_size_override("font_size", 26)
