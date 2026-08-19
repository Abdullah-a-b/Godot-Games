extends Control

func _ready():
	await get_tree().create_timer(2.5).timeout
	$AnimationPlayer.play("seventh")
	$LableSound.play()
	await get_tree().create_timer(3.9).timeout
	$LableSound.stop()

func _on_skip_pressed():
	get_tree().queue_delete($".")
	get_tree().paused = false
	$Music.stop()
	$"../../GameSound".play()


func _on_button_2_pressed():
	$AnimationPlayer.play("eighth")
	$LableSound.play()
	$Next.visible = false
	await get_tree().create_timer(4.1).timeout
	$LableSound.stop()

func _on_next_2_pressed():
	$AnimationPlayer.play("fifth")
	$LableSound.play()
	$Next2.visible = false
	await get_tree().create_timer(1.8).timeout
	$LableSound.stop()

func _on_next_3_pressed():
	$AnimationPlayer.play("sixth")
	$LableSound.play()
	$Next3.visible = false
	await get_tree().create_timer(1.8).timeout
	$LableSound.stop()

func _on_next_4_pressed():
	$AnimationPlayer.play("st")
	$LableSound.play()
	$Next4.visible = false
	await get_tree().create_timer(1.5).timeout
	$LableSound.stop()

func _on_next_8_pressed():
	$AnimationPlayer.play("nineth")
	$LableSound.play()
	$Next8.visible = false
	await get_tree().create_timer(3.7).timeout
	$LableSound.stop()

func _on_next_5_pressed():
	$Label.visible = false
	$AnimationPlayer.play("nd")
	$LableSound.play()
	$Next5.visible = false
	await get_tree().create_timer(3).timeout
	$LableSound.stop()

func _on_next_6_pressed():
	$Label2.visible = false
	$AnimationPlayer.play("rd")
	$LableSound.play()
	$Next6.visible = false
	await get_tree().create_timer(1.3).timeout
	$LableSound.stop()

func _on_next_7_pressed():
	$Label3.visible = false
	$AnimationPlayer.play("th")
	$LableSound.play()
	$Next7.visible = false
	await get_tree().create_timer(1.4).timeout
	$LableSound.stop()

func _on_done_pressed():
	get_tree().queue_delete($".")
	get_tree().paused = false
	$Music.stop()
	$"../../GameSound".play()
