extends Node

@export var coin_scene: PackedScene
@export var playtime = 30
@export var powerup_scene: PackedScene
@export var cactus_scene: PackedScene

var level = 1
var score = 0
var time_left = 0
var screensize = Vector2.ZERO
var playing = false


func _ready() -> void:
	screensize = get_viewport().get_visible_rect().size
	$Player.screensize = screensize
	$Player.hide()
	
func new_game() -> void:
	playing = true
	level = 1
	score = 0
	time_left = playtime
	$Player.start()
	$Player.show()
	$GameTimer.start()
	spawn_coins()
	
func spawn_coins() -> void:
	$LevelSound.play()
	var c: Node
	for i in level + 4:
		spawn(coin_scene.instantiate())
	for i in level + 40:
		spawn(cactus_scene.instantiate())
		
func spawn(n: Node) -> void:
	add_child(n)
	n.screensize = screensize
	n.set_spawn()
	
func _process(delta : float) -> void:
	if playing and get_tree().get_nodes_in_group('coins').is_empty():
		level += 1
		time_left += 5
		$HUD.update_timer(time_left)
		spawn_coins()
		start_powerup_timer()

func start_powerup_timer() -> void:
	$PowerupTimer.start(randi_range(2, 5))

func _on_game_timer_timeout() -> void:
	time_left -= 1
	$HUD.update_timer(time_left)
	if time_left <= 0:
		game_over()

func _on_player_hurt() -> void:
	game_over()

func _on_player_pickup(type) -> void:
	match type:
		"coin":
			$CoinSound.play()
			score += 1
			$HUD.update_score(score)
		"powerup":
			$PowerupSound.play()
			time_left += 5
			$HUD.update_timer(time_left)

func game_over() -> void:
	$EndSound.play()
	playing = false
	$GameTimer.stop()
	get_tree().call_group("coins", "queue_free")
	get_tree().call_group("obstacles", "queue_free")
	get_tree().call_group("powerups", "queue_free")
	$HUD.show_game_over()
	$Player.die()
	
func _on_hud_start_game() -> void:
	new_game()
	$HUD.update_score(score)
	$HUD.update_timer(time_left)


func _on_powerup_timer_timeout() -> void:
	var p = powerup_scene.instantiate()
	add_child(p)
	p.screensize = screensize
	p.set_spawn()
	
