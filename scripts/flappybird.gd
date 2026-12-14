
extends Node2D

@export var pipe_scene: PackedScene

var game_over = false

func _ready():
	$PipeTimer.timeout.connect(spawn_pipe)
	$Bird.crashed.connect(end_game)

	$CanvasLayer/GameOverLabel.visible = false
	$CanvasLayer/RestartButton.visible = false

	$CanvasLayer/RestartButton.pressed.connect(restart_game)

func spawn_pipe():

	if game_over:
		return

	var pipe = pipe_scene.instantiate()
	add_child(pipe)

	pipe.position = Vector2(
		1200,
		randf_range(250, 400)
	)

func end_game():
	game_over = true
	$PipeTimer.stop()
	get_tree().call_group("pipes", "stop_moving")
	$BackgroundMusic.stop()
	$CanvasLayer/GameOverLabel.visible = true
	$CanvasLayer/RestartButton.visible = true
	
	
func restart_game():
	get_tree().reload_current_scene()
