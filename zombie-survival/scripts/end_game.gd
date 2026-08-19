extends Control

var has_continue = false

func _ready():
	has_continue = true
	save_continue()

func _on_restart_button_pressed():
	get_tree().change_scene_to_file("res://scenes/continue_black_loading_screen.tscn")
	get_tree().paused = false

func _on_quit_pressed():
	get_tree().change_scene_to_file("res://scenes/main_menu.tscn")
	get_tree().paused = false

func save_continue():
	var file = FileAccess.open("user://continue.dat" , FileAccess.WRITE)
	file.store_var(has_continue)
