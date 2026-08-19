extends Control

var fullscreen = true
var borderless = true
var v_sync = true

func _ready():
	load_video()
	%FullScreen.button_pressed = fullscreen
	%Borderless.button_pressed = borderless
	%Vsync.button_pressed = v_sync

func _on_full_screen_toggled(button_pressed):
	if button_pressed == false:
		DisplayServer.window_set_mode(DisplayServer.WINDOW_MODE_WINDOWED)
		fullscreen = false
		save_video()
	else:
		DisplayServer.window_set_mode(DisplayServer.WINDOW_MODE_FULLSCREEN)
		fullscreen = true
		save_video()

func _on_borderless_toggled(button_pressed):
	if button_pressed == false:
		get_window().borderless = false
		borderless = false
		save_video()
	else:
		get_window().borderless = true
		borderless = true
		save_video()

func _on_vsync_toggled(button_pressed):
	if button_pressed == false:
		DisplayServer.window_set_vsync_mode(DisplayServer.VSYNC_DISABLED)
		v_sync = false
		save_video()
	else:
		DisplayServer.window_set_vsync_mode(DisplayServer.VSYNC_ENABLED)
		v_sync = true
		save_video()

func save_video():
	var file = FileAccess.open("user://video.dat", FileAccess.WRITE)
	var data = {
		'Fullscreen': fullscreen,
		'Borderless': borderless,
		'V_Sync': v_sync
	}
	file.store_var(data)

func load_video():
	var file = FileAccess.open("user://video.dat", FileAccess.READ)
	if file != null:
		var data = file.get_var()
		fullscreen = data.Fullscreen
		borderless = data.Borderless
		v_sync = data.V_Sync

func _on_back_from_video_pressed():
	$".".visible = false
