extends CharacterBody2D

signal crashed

const GRAVITY = 1000.0
const FLAP_POWER = -400.0
const DEATH_GRAVITY = 1200.0

var alive = true

@onready var animated_sprite = $AnimatedSprite2D

func _physics_process(delta):
	if alive:
		velocity.y += GRAVITY * delta

		if Input.is_action_just_pressed("flap"):
			velocity.y = FLAP_POWER
			animated_sprite.play("fly")

		move_and_slide()

		if get_slide_collision_count() > 0:
			die()
	else:
		velocity.y += DEATH_GRAVITY * delta
		move_and_slide()

func die():
	if not alive:
		return

	alive = false
	animated_sprite.play("dead")
	$DeathSound.play()
	crashed.emit()

	
