extends Node

@onready var music: AudioStreamPlayer = $Music

func _ready():
	if not music.playing:
		music.play()
