extends Control

var fullscreen = true
var borderless = true
var v_sync = true

func _ready():
	$Control.hide()
	load_video()
	
	if fullscreen == true:
		DisplayServer.window_set_mode(DisplayServer.WINDOW_MODE_FULLSCREEN)
	if fullscreen == false:
		DisplayServer.window_set_mode(DisplayServer.WINDOW_MODE_WINDOWED)
	
	if borderless == true:
		get_window().borderless = true
	if borderless == false:
		get_window().borderless = false
	
	if v_sync == true:
		DisplayServer.window_set_vsync_mode(DisplayServer.VSYNC_ENABLED)
	if v_sync == false:
		DisplayServer.window_set_vsync_mode(DisplayServer.VSYNC_DISABLED)

func _on_timer_timeout():
	$Control.show()
	$Control/Label.hide()

func _on_timer_2_timeout():
	$Control/Label.show()
	$Control/AnimationPlayer.play("Logo")
	$LableSound.play(0.5)

func _on_timer_3_timeout():
	$LableSound.stop()
	$Control/AnimationPlayer2.play("logo_end")
	await get_tree().create_timer(6).timeout
	get_tree().change_scene_to_file("res://scenes/main_menu.tscn")

func load_video():
	var file = FileAccess.open("user://video.dat", FileAccess.READ)
	if file != null:
		var data = file.get_var()
		fullscreen = data.Fullscreen
		borderless = data.Borderless
		v_sync = data.V_Sync
