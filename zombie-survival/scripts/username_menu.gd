extends Control

@onready var username = $CenterContainer/PanelContainer/MarginContainer/VBoxContainer/username

func _ready():
	$AudioStreamPlayer.play()

func _on_button_next_pressed():
	if username.text != "":
		Global.current_player_username = username.text
		save_name()
		await get_tree().create_timer(0.7).timeout
		get_tree().change_scene_to_file("res://scenes/main.tscn")

func save_name():
	var file = FileAccess.open("user://username.dat" , FileAccess.WRITE)
	file.store_var(Global.current_player_username)
