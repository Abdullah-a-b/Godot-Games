extends Node2D

@export var zombie_scenes: Array[PackedScene] = []

var rand_x
var rand_y

var game_ex = 1000

var has_entered = false

@onready var winner = $Game_UI/Control
@onready var win = $WinSound
@onready var game = $GameSound
@onready var player = $Player
@onready var dagger_container = $DaggerContainer
@onready var timer = $Timer
@onready var gos = $Screens/GameOverScreen

func _ready():
	has_entered = true
	save_data()
	$UI/Control/EndTimer.start()
	winner.hide()
	player.global_position = $"Spawn_locations/1".global_position
	player.dagger_shoot.connect(_on_player_shoot)
	player.died.connect(_on_player_died)
	get_tree().paused = false
	await get_tree().create_timer(0.85).timeout
	$Screens/Instructions.visible = true
	$Screens/Instructions/Music.play()
	get_tree().paused = true

func _process(_delta):
	$UI/Control/Label.text = str($UI/Control/ProgressBar.value)
	if timer.wait_time > 0.5:
		timer.wait_time -= _delta*0.005
	elif timer.wait_time < 0.5:
		timer.wait_time = 0.5

func _physics_process(delta):
	$UI/Control/Coin.text = "Coins: " + str(Global.coin)

func _on_timer_timeout():
	randomize()
	for i in range(1):
		var meteor = zombie_scenes.pick_random().instantiate()
		rand_x = randf_range(0, 4000)
		rand_y = randf_range(0, 2200)
		meteor.position = Vector2(rand_x, rand_y)
		add_child(meteor)
		meteor.died.connect(_on_zombie_die)

func _on_end_timer_timeout():
	await get_tree().create_timer(1).timeout
	$UI/Control/ProgressBar.value -= 1
	$UI/Control/Label.text = str($UI/Control/ProgressBar.value)
	if $UI/Control/ProgressBar.value == 0:
		$UI/Control/EndTimer.stop()
		get_tree().paused = true
		Global.ex += game_ex
		save_ex()
		winner.show()
		win.play()
		game.stop()
		$Timer.stop()
		await get_tree().create_timer(7).timeout
		$Screens/End_Game.visible = true
		winner.hide()
		win.stop()

func _on_player_shoot(DAGGER, location):
	var dagger = DAGGER.instantiate()
	dagger.global_position = location
	dagger.rotation = player.rotation
	dagger_container.add_child(dagger)

func _on_player_died():
	$UI/Control/Coin.visible = false
	await get_tree().create_timer(1).timeout
	gos.visible = true
	get_tree().paused = true

func save_data():
	var file = FileAccess.open("user://entered.dat" , FileAccess.WRITE)
	file.store_var(has_entered)

func _on_zombie_die(drop_scenes , pos , ex):
	var h = drop_scenes.pick_random().instantiate()
	var zombie = preload("res://scripts/Zombie.gd")
	var z = zombie.new()
	h.position = pos
	add_child(h)
	Global.ex += ex
	z.save_ex()

func save_ex():
	var file = FileAccess.open("user://ex.dat" , FileAccess.WRITE)
	file.store_var(Global.ex)


func _on_button_pressed():
	if InputEventScreenTouch:
		$Screens/Button.scale = Vector2(0.9, 0.9)
		await get_tree().create_timer(0.1).timeout
		$Screens/Button.scale = Vector2(1, 1)
		$Player/UI.visible = false
		$UI/Control/Coin.visible = false
		$Screens/Options.visible = true
		get_tree().paused = true
