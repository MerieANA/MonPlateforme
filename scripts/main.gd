extends Node2D

func _ready():
	var music = AudioStreamPlayer.new()
	add_child(music)
	music.stream = load("res://assets/sounds/music.ogg")
	music.volume_db = -12.0
	music.play()
