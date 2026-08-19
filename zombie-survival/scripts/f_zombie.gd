extends CharacterBody2D

class_name F_Zombie

signal died(drop_scenes , pos , ex)

var drop_scenes: Array[PackedScene] = [
	preload("res://scenes/health.tscn"),
	preload("res://scenes/coin.tscn")
]

var SPEED: float = 270.0
var h = Vector2.ZERO

var f_zombie_ex = 400

@onready var player = get_tree().get_first_node_in_group("Player")

@onready var sprite = $Sprite
@onready var collShape = $CollisionShape2D
@onready var hurtbox = $Hurtbox
@onready var hit = $HitSound
@onready var zombie = $"Zombie Sound"
@onready var healthbar = $Control/HealthBar
@onready var death = $DeathSound
@onready var hit_timer = $HitTimer

func _ready():
	zombie.play()
	$AnimationPlayer.play("Idle")
	healthbar.value = 100

func _physics_process(_delta):
	if player != null:
		if !healthbar.value == 0:
			var direction = global_position.direction_to(player.global_position)
			velocity = direction * SPEED
			move_and_slide()
			if !$RayCast2D.is_colliding():
				$AnimationPlayer.play("Walk")

			if player.position.x < position.x:
				sprite.scale.x = -0.35
				$RayCast2D.scale.x = -60
				$RayCast2D.scale.y = -2.5
			if player.position.x > position.x:
				sprite.scale.x = 0.35
				$RayCast2D.scale.x = 60
				$RayCast2D.scale.y = 2.5

			if $RayCast2D.is_colliding():
				$AnimationPlayer.play("Attack")
	else:
		velocity = Vector2.ZERO

func die():
	queue_free()

func _on_hurtbox_area_entered(hitbox):
	if hitbox.is_in_group("Projectile"):
		hitbox.destroy()
		healthbar.value -= Damage.damage
		modulate = Color(5, 5, 5, 1)
		SPEED = 170.0
		await get_tree().create_timer(0.25).timeout
		SPEED = 270.0
		hit_timer.start()
		hit.play()
		zombie.stop()
		await get_tree().create_timer(1).timeout
		zombie.play()
		if healthbar.value == 0:
			$AnimationPlayer.play("Die")
			collShape.visible = false
			healthbar.value = 0
			$HitBox/CollisionShape2D.disabled = true
			$HitBox/CollisionShape2D.visible = false
			$RayCast2D.visible = false
			hit.stop()
			zombie.stop()
			death.play()
			await get_tree().create_timer(2).timeout
			die()
			died.emit(drop_scenes, global_position, f_zombie_ex)

func _on_hit_timer_timeout():
	modulate = Color(1, 1, 1, 1)

func save_ex():
	var file = FileAccess.open("user://ex.dat" , FileAccess.WRITE)
	file.store_var(Global.ex)
