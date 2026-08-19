extends Control

var master_bus = AudioServer.get_bus_index("Master")
var music_bus = AudioServer.get_bus_index("Music")
var soundfx_bus = AudioServer.get_bus_index("Sound FX")

var master = 0
var music = 0
var sound_fx = 0

func _ready():
	load_audio()
	%Master.value = master
	%Music.value = music
	%"Sound FX".value = sound_fx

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
	$".".visible = false
