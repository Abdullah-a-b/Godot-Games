extends CanvasLayer

var has_entered = false

func _ready():
	load_entered()
	Global.selected_ship = 'character1'
	$AudioStreamPlayer.play()
	if has_entered:
		$Main/CenterContainer/PanelContainer/MarginContainer/VBoxContainer/ButtonContinue.visible = true

func _on_button_play_pressed():
	#await get_tree().create_timer(0.001).timeout
	$AudioStreamPlayer.stop()
	get_tree().change_scene_to_file("res://scenes/loading_screen.tscn")

func _on_button_quit_pressed():
	get_tree().quit()


func _on_button_continue_pressed():
	var file = FileAccess.open("user://username.dat" , FileAccess.READ)
	if file != null:
		Global.current_player_username = file.get_var()
		if Global.current_player_username != "":
			await get_tree().create_timer(0.4).timeout
			get_tree().change_scene_to_file("res://scenes/main.tscn")
		else:
			Global.current_player_username = ""
	else:
		Global.current_player_username = ""

func load_entered():
	var file = FileAccess.open("user://entered.dat" , FileAccess.READ)
	if file != null:
		has_entered = file.get_var()
	else:
		has_entered = false


func _on_button_settings_pressed():
	get_tree().change_scene_to_file("res://scenes/settings.tscn")
