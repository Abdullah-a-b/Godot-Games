extends Control


func _on_video_button_pressed():
	$"../VideoSetting".visible = true

func _on_audio_button_pressed():
	$"../AudioSetting".visible = true
