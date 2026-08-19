extends Control

func _ready():
	$AnimationPlayer.play("load")
	await get_tree().create_timer(4).timeout
	get_tree().change_scene_to_file("res://scenes/Game2.tscn")
