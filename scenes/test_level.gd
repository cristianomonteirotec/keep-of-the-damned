extends Node3D

const ENEMY_SCENE: PackedScene = preload("res://scenes/enemy.tscn")
const TOWER_SCENE: PackedScene = preload("res://scenes/tower.tscn")
const HEAVY_TOWER_SCENE: PackedScene = preload("res://scenes/heavy_tower.tscn")
const TOTAL_WAVES: int = 3
const TOWER_COST: int = 2
const UPGRADE_COST: int = 2

@onready var placement_manager: PlacementManager = $PlacementManager

var enemies_to_spawn: int = 0
var active_enemies: int = 0
var wave_number: int = 0
var fortress_health: int = 10
var coins: int = 4
var starting_tower: Tower


func spawn_enemy() -> void:
	var spawn_marker := $EnemySpawn as Marker3D
	var new_enemy := ENEMY_SCENE.instantiate() as Enemy
	new_enemy.position = spawn_marker.position
	new_enemy.target_x = $Gate.position.x
	active_enemies += 1
	new_enemy.tree_exited.connect(_on_enemy_exited)
	new_enemy.reached_gate.connect(_on_enemy_reached_gate)
	new_enemy.killed.connect(_on_enemy_killed)
	new_enemy.health += wave_number - 1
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
	if fortress_health == 0:
		return
	if enemies_to_spawn == 0 and active_enemies == 0:
		print("Wave ", wave_number, " complete!")
		if wave_number < TOTAL_WAVES:
			$HUD/TopButtons/StartWaveButton.text = "Start Wave " + str(wave_number + 1)
			$HUD/TopButtons/StartWaveButton.disabled = false
		else:
			$HUD/TopButtons/StartWaveButton.text = "Victory"
			$HUD/RestartButton.show()
			print("All waves complete!")

func _print_wave_status(event: String) -> void:
	print(event, " | Left to spawn: ", enemies_to_spawn, " | Active ", active_enemies)

func _on_start_wave_button_pressed() -> void:
	$HUD/TopButtons/StartWaveButton.disabled = true
	wave_number += 1
	print("Wave ", wave_number, " started!")
	enemies_to_spawn = 3 + (wave_number - 1) * 2
	spawn_enemy()
	$SpawnTimer.start()
	
func _ready() -> void:
	_update_fortress_health_label()
	if OS.has_feature("android"):
		var start_button := $HUD/TopButtons/StartWaveButton as Button
		start_button.custom_minimum_size = Vector2(240, 72)
		start_button.add_theme_font_size_override("font_size", 26)
		var build_tower_button := $HUD/TowerShop/ShopItems/BuildTowerButton as Button
		build_tower_button.custom_minimum_size = Vector2(240, 72)
		build_tower_button.add_theme_font_size_override("font_size", 26)
		var build_heavy_tower_button := $HUD/TowerShop/ShopItems/BuildHeavyTowerButton as Button
		build_heavy_tower_button.custom_minimum_size = Vector2(240, 72)
		build_heavy_tower_button.add_theme_font_size_override("font_size", 26)
		var restart_button := $HUD/RestartButton as Button
		restart_button.custom_minimum_size = Vector2(240, 72)
		restart_button.add_theme_font_size_override("font_size", 26)
		var upgrade_tower_button := $HUD/TowerShop/ShopItems/UpgradeTowerButton as Button
		upgrade_tower_button.custom_minimum_size = Vector2(240, 72)
		upgrade_tower_button.add_theme_font_size_override("font_size", 26)
		var tower_shop_button := $HUD/TopButtons/TowerShopButton as Button
		tower_shop_button.custom_minimum_size = Vector2(240, 72)
		tower_shop_button.add_theme_font_size_override("font_size", 26)
		
		build_tower_button.position.x = start_button.position.x + start_button.custom_minimum_size.x + 16.0
		restart_button.position = Vector2(
			start_button.position.x,
			$HUD/CoinsLabel.position.y + 48.0
		)
		
		var health_label := $HUD/FortressHealthLabel as Label
		health_label.add_theme_font_size_override("font_size", 26)
		var coins_label := $HUD/CoinsLabel as Label
		coins_label.add_theme_font_size_override("font_size", 26)
		var upgrade_tower_info_label := $HUD/TowerShop/ShopItems/UpgradeTowerInfoLabel as Label
		upgrade_tower_info_label.add_theme_font_size_override("font_size", 26)
		var build_tower_info_label := $HUD/TowerShop/ShopItems/BuildTowerInfoLabel as Label
		build_tower_info_label.add_theme_font_size_override("font_size", 26)
		var build_heavy_tower_info_label := $HUD/TowerShop/ShopItems/BuildHeavyTowerInfoLabel as Label
		build_heavy_tower_info_label.add_theme_font_size_override("font_size", 26)
	_update_coins_label()
	placement_manager.placement_requested.connect(_on_placement_requested)
	placement_manager.preview_updated.connect(_on_preview_updated)

func _on_enemy_reached_gate() -> void:
	if fortress_health == 0:
		return
	fortress_health = maxi(fortress_health - 1, 0)
	_update_fortress_health_label()
	print("Fortress HP: ", fortress_health)
	if fortress_health == 0:
		_end_run_in_defeat()
	
func _update_fortress_health_label() -> void:
	$HUD/FortressHealthLabel.text = "Fortress HP: " + str(fortress_health)
	
func _end_run_in_defeat() -> void:
	$SpawnTimer.stop()
	$HUD/TopButtons/StartWaveButton.disabled = true
	$HUD/TopButtons/StartWaveButton.text = "Game Over"
	$HUD/RestartButton.show()
	get_tree().paused = true

func _on_restart_button_pressed() -> void:
	get_tree().paused = false
	get_tree().reload_current_scene()
	
func _on_enemy_killed() -> void:
	coins += 1
	_update_coins_label()
	print("Coins: ", coins)

func _update_coins_label() -> void:
	$HUD/CoinsLabel.text = "Coins: " + str(coins)

func _on_build_tower_button_pressed() -> void:
	placement_manager.begin_placement(TOWER_SCENE)
	$HUD/PlacementControls.show()
	
func _on_build_heavy_tower_button_pressed() -> void:
	placement_manager.begin_placement(HEAVY_TOWER_SCENE)
	$HUD/PlacementControls.show()

func _buy_tower(tower_scene: PackedScene, placement_position: Vector3) -> bool:
	if coins < TOWER_COST:
		return false
	var new_tower := tower_scene.instantiate() as Tower
	new_tower.position = to_local(placement_position)
	add_child(new_tower)
	if starting_tower == null:
		starting_tower = new_tower
	coins -= TOWER_COST
	_update_coins_label()
	return true

func _on_upgrade_tower_button_pressed() -> void:
	if coins < UPGRADE_COST:
		return
	if not is_instance_valid(starting_tower):
		return
	if not starting_tower.apply_upgrade():
		return
	coins -= UPGRADE_COST
	_update_coins_label()
	$HUD/TowerShop/ShopItems/UpgradeTowerButton.disabled = true
	
func _on_tower_shop_button_pressed() -> void:
	if $HUD/TowerShop.visible == false:
		$HUD/TowerShop.visible = true
		$HUD/TopButtons/TowerShopButton.text = "Hide Tower Shop"
	else:
		$HUD/TowerShop.visible = false
		$HUD/TopButtons/TowerShopButton.text = "Tower Shop"


func _on_confirm_placement_button_pressed() -> void:
	placement_manager.confirm_placement()


func _on_cancel_placement_button_pressed() -> void:
	placement_manager.cancel_placement()
	$HUD/PlacementControls.hide()

func _on_placement_requested(tower_scene: PackedScene, placement_position : Vector3) -> void:
	if _buy_tower(tower_scene, placement_position):
		placement_manager.cancel_placement()
		$HUD/PlacementControls.hide()

func _on_preview_updated(world_position: Vector3, valid: bool, preview_visible: bool) -> void:
	$HUD/PlacementControls/ConfirmPlacementButton.disabled = not valid
	if not preview_visible:
		return
	var screen_position: Vector2 = $Camera3D.unproject_position(world_position)
	var controls: HBoxContainer = $HUD/PlacementControls
	
	var desired_position: Vector2 = screen_position - Vector2(controls.size.x / 2.0, controls.size.y + 10.0)
	var viewport_size: Vector2 = get_viewport().get_visible_rect().size

	controls.position.x = clampf(desired_position.x, 10.0, viewport_size.x - controls.size.x - 10.0)
	controls.position.y = clampf(desired_position.y, 10.0, viewport_size.y - controls.size.y - 10.0)
