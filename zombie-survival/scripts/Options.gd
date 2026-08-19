extends Control

@onready var menu = $Menu
@onready var options = $Options
@onready var video = $Video
@onready var audio = $Audio

var master = 0
var music = 0
var sound_fx = 0

var fullscreen = true
var borderless = true
var v_sync = true

func _ready():
	load_video()
	load_audio()
	
	$Audio/HBoxContainer/Slider/Master.value = master
	$Audio/HBoxContainer/Slider/Music.value = music
	$"Audio/HBoxContainer/Slider/Sound FX".value = sound_fx
	
	$Video/HBoxContainer/Checks/FullScreen.button_pressed = fullscreen
	$Video/HBoxContainer/Checks/Borderless.button_pressed = borderless
	$Video/HBoxContainer/Checks/Vsync.button_pressed = v_sync

func _process(_delta):
	if Input.is_action_just_pressed("ui_end"):
		toggle()

func toggle():
	visible = !visible
	get_tree().paused = visible
	$"../../Player/UI".visible = true
	$"../../UI/Control/Coin".visible = true

func _on_Start_pressed():
	toggle()


func _on_Options_pressed():
	show_and_hide(options, menu)

func show_and_hide(first, second):
	first.show()
	second.hide()

func _on_Exit_pressed():
	get_tree().change_scene_to_file("res://scenes/main.tscn")


func _on_Video_pressed():
	show_and_hide(video, options)


func _on_Audio_pressed():
	show_and_hide(audio, options)


func _on_BackFromOptions_pressed():
	show_and_hide(menu, options)


func _on_FullScreen_toggled(button_pressed):
	if button_pressed == false:
		DisplayServer.window_set_mode(DisplayServer.WINDOW_MODE_WINDOWED)
		fullscreen = false
		save_video()
	else:
		DisplayServer.window_set_mode(DisplayServer.WINDOW_MODE_FULLSCREEN)
		fullscreen = true
		save_video()


func _on_Borderless_toggled(button_pressed):
	if button_pressed == false:
		get_window().borderless = false
		borderless = false
		save_video()
	else:
		get_window().borderless = true
		borderless = true
		save_video()


func _on_Vsync_toggled(button_pressed):
	if button_pressed == false:
		DisplayServer.window_set_vsync_mode(DisplayServer.VSYNC_DISABLED)
		v_sync = false
		save_video()
	else:
		DisplayServer.window_set_vsync_mode(DisplayServer.VSYNC_ENABLED)
		v_sync = true
		save_video()


func _on_BackFromVideo_pressed():
	show_and_hide(options, video)

var master_bus = AudioServer.get_bus_index("Master")
var music_bus = AudioServer.get_bus_index("Music")
var soundfx_bus = AudioServer.get_bus_index("Sound FX")

func _on_Master_value_changed(value):
	AudioServer.set_bus_volume_db(master_bus, value)
	
	master = value
	save_audio()
	
	if value == -30:
		AudioServer.set_bus_mute(master_bus, true)
	else:
		AudioServer.set_bus_mute(master_bus, false)


func _on_Music_value_changed(value):
	AudioServer.set_bus_volume_db(music_bus, value)
	
	music = value
	save_audio()
	
	if value == -30:
		AudioServer.set_bus_mute(music_bus, true)
	else:
		AudioServer.set_bus_mute(music_bus, false)


func _on_Sound_FX_value_changed(value):
	AudioServer.set_bus_volume_db(soundfx_bus, value)
	
	sound_fx = value
	save_audio()
	
	if value == -30:
		AudioServer.set_bus_mute(soundfx_bus, true)
	else:
		AudioServer.set_bus_mute(soundfx_bus, false)


func _on_BackFromAudio_pressed():
	show_and_hide(options, audio)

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
