extends Control

var has_entered = false

var has_played = false

var tween : Tween

var e = 0

func _ready():
	get_tree().paused = false
	$Control.visible = false
	load_ex()
	load_e()
	load_coin()
	load_level()
	load_max_ex()
	load_anim()
	load_entered()
	
	$ProgressBar.max_value = Global.max_ex
	$ProgressBar.value = e

	if tween:
		tween.kill()
	else:
		if $ProgressBar.value < Global.ex:
			tween = create_tween()
			tween.tween_property($ProgressBar, "value", Global.ex, 3)
			await tween.finished
			e = Global.ex
			save_e()
	
	$AudioStreamPlayer.play()
	
	if has_played:
		$AnimationPlayer.stop()

func _physics_process(delta):
	var file = FileAccess.open("user://username.dat" , FileAccess.READ)
	if file != null:
		$PanelContainer/username_label.text = "UserName: " + str(Global.current_player_username)
	else:
		$PanelContainer/username_label.text = "UserName: " + str(Global.current_player_username)
	
	$ProgressBar.max_value = Global.max_ex
	
	$max_ex_label.text = "max_ex: " + str(Global.max_ex)
	$level_label.text = "level: " + str(Global.level)
	$panelCoin/Coin.text = "Coins: " + str(Global.coin)
	
	if $ProgressBar.value >= Global.max_ex and Global.level < 8:
		$ProgressBar.value = 0
		Global.level += 1
		Global.ex = Global.ex - Global.max_ex
		e = Global.ex
		save_e()
		Global.level_new.emit(Global.level)
		save_ex()
		save_level()
		
		if tween:
			tween.kill()
		else:
			if $ProgressBar.value < e:
				tween = create_tween()
				tween.tween_property($ProgressBar, "value", e, 3)
				await tween.finished
				Global.ex = e
				save_ex()
		
		if Global.level == 1:
			_on_level_1()
			save_level()
			_on_new_e(Global.ex)
		if Global.level == 2:
			_on_level_2()
			save_level()
			_on_new_e(Global.ex)
		if Global.level == 3:
			_on_level_3()
			save_level()
			_on_new_e(Global.ex)
		if Global.level == 4:
			_on_level_4()
			save_level()
			_on_new_e(Global.ex)
		if Global.level == 5:
			_on_level_5()
			save_level()
			_on_new_e(Global.ex)
		if Global.level == 6:
			_on_level_6()
			save_level()
			_on_new_e(Global.ex)
		if Global.level == 7:
			_on_level_7()
			save_level()
			_on_new_e(Global.ex)
		if Global.level == 8:
			_on_level_8()
			save_level()
			_on_new_e(Global.ex)
		if Global.level >= 9:
			Global.level = 8
			Global.level_new.emit(Global.level)
			Global.ex = Global.max_ex
			save_ex()
			save_level()
			_on_new_e(Global.ex)

func _on_button_play_pressed():
	if InputEventScreenTouch:
		$"ButtonPlay/Play-button-icon-in-yellow-color-on-transparent-background-png".scale = Vector2(0.09, 0.09)
		$AudioStreamPlayer.stop()
		await get_tree().create_timer(0.1).timeout
		$"ButtonPlay/Play-button-icon-in-yellow-color-on-transparent-background-png".scale = Vector2(0.1, 0.1)
		if has_entered:
			await get_tree().create_timer(0.3).timeout
			get_tree().change_scene_to_file("res://scenes/Game2.tscn")
		else:
			get_tree().change_scene_to_file("res://scenes/Game.tscn")

func load_entered():
	var file = FileAccess.open("user://entered.dat" , FileAccess.READ)
	if file != null:
		has_entered = file.get_var()
	else:
		has_entered = false

func save_level():
	var file = FileAccess.open("user://level.dat" , FileAccess.WRITE)
	file.store_var(Global.level)

func save_max_ex():
	var file = FileAccess.open("user://max_ex.dat" , FileAccess.WRITE)
	file.store_var(Global.max_ex)

func load_max_ex():
	var file = FileAccess.open("user://max_ex.dat" , FileAccess.READ)
	if file != null:
		Global.max_ex = file.get_var()
	else:
		Global.max_ex = 23000

func load_level():
	var file = FileAccess.open("user://level.dat" , FileAccess.READ)
	if file != null:
		Global.level = file.get_var()
	else:
		Global.level = 0

func save_ex():
	var file = FileAccess.open("user://ex.dat" , FileAccess.WRITE)
	file.store_var(Global.ex)

func save_e():
	var file = FileAccess.open("user://e.dat" , FileAccess.WRITE)
	file.store_var(e)

func load_ex():
	var file = FileAccess.open("user://ex.dat" , FileAccess.READ)
	if file != null:
		Global.ex = file.get_var()
	else:
		Global.ex = 0

func load_e():
	var file = FileAccess.open("user://e.dat" , FileAccess.READ)
	if file != null:
		e = file.get_var()
	else:
		e = 0

func load_coin():
	var file = FileAccess.open("user://coin.dat" , FileAccess.READ)
	if file != null:
		Global.coin = file.get_var()
	else:
		Global.coin = 0

func save_anim():
	var file = FileAccess.open("user://anim.dat" , FileAccess.WRITE)
	file.store_var(has_played)

func load_anim():
	var file = FileAccess.open("user://anim.dat" , FileAccess.READ)
	if file != null:
		has_played = file.get_var()
	else:
		has_played = false

func _on_button_back_pressed():
	if InputEventScreenTouch:
		$ButtonBack.scale = Vector2(0.9, 0.9)
		await get_tree().create_timer(0.1).timeout
		$ButtonBack.scale = Vector2(1, 1)
		await get_tree().create_timer(0.3).timeout
		get_tree().change_scene_to_file("res://scenes/main_menu.tscn")
		$AudioStreamPlayer.stop()


func _on_button_shop_pressed():
	if InputEventScreenTouch:
		$ButtonShop.scale = Vector2(0.9, 0.9)
		$Shop.visible = true
		$Shop/Anim.play("TransIn")
		await get_tree().create_timer(0.1).timeout
		$ButtonShop.scale = Vector2(1, 1)

func _on_level_1():
	$AnimationPlayer.play("level_up")
	Global.max_ex = 25000
	save_max_ex()

func _on_level_2():
	$AnimationPlayer.play("level_up")
	Global.max_ex = 30000
	save_max_ex()

func _on_level_3():
	$AnimationPlayer.play("level_up")
	Global.max_ex = 35000
	save_max_ex()

func _on_level_4():
	$AnimationPlayer.play("level_up")
	Global.max_ex = 40000
	save_max_ex()

func _on_level_5():
	$AnimationPlayer.play("level_up")
	Global.max_ex = 45000
	save_max_ex()

func _on_level_6():
	$AnimationPlayer.play("level_up")
	Global.max_ex = 50000
	save_max_ex()

func _on_level_7():
	$AnimationPlayer.play("level_up")
	Global.max_ex = 55000
	save_max_ex()

func _on_level_8():
	Global.max_ex = 60000
	save_max_ex()
	$AnimationPlayer.play("level_up")
	await $AnimationPlayer.animation_finished
	has_played = true
	save_anim()


func _on_progress_bar_value_changed(value):
	$ex_label.text = "ex: " + str(value) if Global.ex > 0 else "ex: " + str(Global.ex)

func _tween():
	e = Global.ex
	save_e()

func _on_new_e(value):
	if value == 60000:
		if tween:
			tween.kill()
			$ProgressBar.value = value
	
	if $ProgressBar.value < value:
		tween = create_tween()
		tween.tween_property($ProgressBar, "value", Global.ex, 3)
		await tween.finished
		e = value
		save_e()


func _on_listbutton_pressed():
	$listbutton.scale = Vector2(0.9, 0.9)
	await get_tree().create_timer(0.1).timeout
	$listbutton.scale = Vector2(1, 1)
	if $SettingPanel.visible == true:
		$AnimationPlayer.play("close_setting")
	else:
		$AnimationPlayer.play("open_setting")
