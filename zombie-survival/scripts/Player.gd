extends CharacterBody2D


class_name Player

signal dagger_shoot(DAGGER, location)
signal died

const SPEED = 300.0
const JUMP_VELOCITY = -400.0

@onready var attackTimer = $Reload_timer
@onready var shoot_point = $Shoot_point
@onready var shoot1 = $ShootSound
@onready var death = $DeathSound
@onready var healthbar = $UI/HealthBar/ProgressBar
@onready var hit_timer = $HitTimer
@onready var anim = $AnimSprite

@export var joystick_left : VirtualJoystick
@export var joystick_right : VirtualJoystick

var move_vector := Vector2.ZERO

# Get the gravity from the project settings to be synced with RigidBody nodes.
var gravity = ProjectSettings.get_setting("physics/2d/default_gravity")

var DAGGER = preload("res://scenes/player_dagger.tscn")

var max_hp = 100
var hp = 100

var shoot_cd := false
var can_shoot = true
var current = 0
var is_alive = true

func _ready():
	healthbar.value = 100
	$UI/HealthBar.value = healthbar.value
	$AnimSprite.play(Global.selected_ship)

func _process(delta: float) -> void:
	move_vector = Vector2.ZERO
	move_vector.x = Input.get_axis("ui_left", "ui_right")
	move_vector.y = Input.get_axis("ui_up", "ui_down")
	position += move_vector * SPEED * delta
	velocity = Vector2(move_vector.x, move_vector.y).normalized()
	#rotate(get_angle_to(get_global_mouse_position()))

	move_and_slide()

	
	if joystick_right and joystick_right.is_pressed:
		rotation = joystick_right.output.angle()

	if joystick_right and joystick_right.is_pressed:
		if joystick_right._tip.global_position:
			if !shoot_cd:
				shoot_cd = true
				shoot()
				await get_tree().create_timer(0.25).timeout
				shoot_cd = false
				shoot1.play()

	$UI/Label.text = str($UI/HealthBar/ProgressBar.value)

func die():
	emit_signal("died")
	queue_free()

func _on_hurt_box_hurt(damage):
	hp -= damage
	modulate = Color(5, 5, 5, 1)
	hit_timer.start()
	healthbar.max_value = max_hp
	healthbar.value = hp
	death.play()
	if healthbar.value == 0:
		save_coin()
		death.play()
		die()
		is_alive = false

func shoot():
	dagger_shoot.emit(DAGGER, shoot_point.global_position)

func _on_hit_timer_timeout():
	modulate = Color(1, 1, 1, 1)


func _on_area_2d_area_entered(area):
	if area.is_in_group("power"):
		hp += 5
		healthbar.value = hp
		$UI/Label.text = str($UI/HealthBar/ProgressBar.value)
		if hp >= 100:
			hp = 100
			healthbar.value = hp
	if area.is_in_group("coin"):
		Global.coin += 10
		save_coin()

func save_coin():
	var file = FileAccess.open("user://coin.dat" , FileAccess.WRITE)
	file.store_var(Global.coin)


func _on_progress_bar_value_changed(value):
	var tween = create_tween()
	tween.tween_property($UI/HealthBar, "value", value, 3)

#func _input(event):
	#if Input.is_action_just_pressed("shoot"):
		#if !shoot_cd:
				#shoot_cd = true
				#shoot()
				#await get_tree().create_timer(0.25).timeout
				#shoot_cd = false
				#shoot1.play()
