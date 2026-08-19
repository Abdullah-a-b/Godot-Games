extends Control

@onready var bar = $CenterContainer/PanelContainer/MarginContainer/VBoxContainer/ProgressBar

func _ready():
	OS.move_to_trash(ProjectSettings.globalize_path("user://entered.dat"))
	OS.move_to_trash(ProjectSettings.globalize_path("user://username.dat"))
	OS.move_to_trash(ProjectSettings.globalize_path("user://ex.dat"))
	OS.move_to_trash(ProjectSettings.globalize_path("user://coin.dat"))
	OS.move_to_trash(ProjectSettings.globalize_path("user://level.dat"))
	OS.move_to_trash(ProjectSettings.globalize_path("user://max_ex.dat"))
	OS.move_to_trash(ProjectSettings.globalize_path("user://skin.dat"))
	OS.move_to_trash(ProjectSettings.globalize_path("user://anim.dat"))
	OS.move_to_trash(ProjectSettings.globalize_path("user://e.dat"))
	OS.move_to_trash(ProjectSettings.globalize_path("user://audio.dat"))
	OS.move_to_trash(ProjectSettings.globalize_path("user://video.dat"))
	
	
	
	$AudioStreamPlayer.play()
	await get_tree().create_timer(0.7).timeout
	$Timer.start()
	$CenterContainer/PanelContainer/MarginContainer/VBoxContainer/AnimationPlayer.play("load")

func _on_timer_timeout():
	bar.value += 1
	if bar.value == 100:
		await get_tree().create_timer(0.7).timeout
		get_tree().change_scene_to_file("res://scenes/username_menu.tscn")
		$AudioStreamPlayer.stop()
