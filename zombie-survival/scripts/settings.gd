extends Control

var fullscreen = true
var borderless = true
var v_sync = true

func _ready():
	$AudioStreamPlayer.play()
	load_video()
	%FullScreen.button_pressed = fullscreen
	%Borderless.button_pressed = borderless
	%Vsync.button_pressed = v_sync
	
	load_audio()
	%Master.value = master
	%Music.value = music
	%"Sound FX".value = sound_fx

func _on_button_video_pressed():
	%ButtonVideo.visible = false
	%ButtonAudio.visible = false
	%BackFromSettings.visible = false
	%Video.visible = true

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
	%Video.visible = false
	%ButtonVideo.visible = true
	%ButtonAudio.visible = true
	%BackFromSettings.visible = true

var master_bus = AudioServer.get_bus_index("Master")
var music_bus = AudioServer.get_bus_index("Music")
var soundfx_bus = AudioServer.get_bus_index("Sound FX")

var master = 0
var music = 0
var sound_fx = 0

func _on_button_audio_pressed():
	%ButtonVideo.visible = false
	%ButtonAudio.visible = false
	%BackFromSettings.visible = false
	%Audio.visible = true

func _on_master_value_changed(value):
	AudioServer.set_bus_volume_db(master_bus, value)
	
	master = value
	save_audio()
	
	if value == -30:
		AudioServer.set_bus_mute(master_bus, true)
	else:
		AudioServer.set_bus_mute(master_bus, false)

func _on_music_value_changed(value):
	AudioServer.set_bus_volume_db(music_bus, value)
	
	music = value
	save_audio()
	
	if value == -30:
		AudioServer.set_bus_mute(music_bus, true)
	else:
		AudioServer.set_bus_mute(music_bus, false)

func _on_sound_fx_value_changed(value):
	AudioServer.set_bus_volume_db(soundfx_bus, value)
	
	sound_fx = value
	save_audio()
	
	if value == -30:
		AudioServer.set_bus_mute(soundfx_bus, true)
	else:
		AudioServer.set_bus_mute(soundfx_bus, false)

func save_audio():
	var file = FileAccess.open("user://audio.dat", FileAccess.WRITE)
	var data = {
		'Master': master,
		'Music': music,
		'Sound_Fx': sound_fx
	}
	file.store_var(data)

func load_audio():
	var file = FileAccess.open("user://audio.dat", FileAccess.READ)
	if file != null:
		var data = file.get_var()
		master = data.Master
		music = data.Music
		sound_fx = data.Sound_Fx

func _on_back_from_audio_pressed():
	%Audio.visible = false
	%ButtonVideo.visible = true
	%ButtonAudio.visible = true
	%BackFromSettings.visible = true


func _on_back_from_settings_pressed():
	get_tree().change_scene_to_file("res://scenes/main_menu.tscn")
