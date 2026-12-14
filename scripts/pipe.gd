
extends Node2D

const SPEED = 250.0
var moving = true

func _ready():
	add_to_group("pipes")

func _process(delta):

	if not moving:
		return

	position.x -= SPEED * delta

	if position.x < -1200:
		queue_free()

func stop_moving():
	moving = false
