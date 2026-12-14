extends Control

func _ready():
	print("START SCENE LOADED")

func _on_play_button_pressed():
	get_tree().change_scene_to_file("res://scenes/flappybird.tscn")
