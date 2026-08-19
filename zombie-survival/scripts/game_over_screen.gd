extends Control

func _on_restart_button_pressed():
	get_tree().change_scene_to_file("res://scenes/restart_black_loading_screen.tscn")
	#get_tree().paused = false

func _on_quit_pressed():
	get_tree().change_scene_to_file("res://scenes/main.tscn")
	#get_tree().paused = false
