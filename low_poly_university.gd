extends Node3D

@export var end_panel: Control

@onready var area: Area3D = $Area3D

var player_near := false
var ending_shown := false

func _ready():
	if end_panel:
		end_panel.visible = false

	area.body_entered.connect(_on_body_entered)

func _input(event):
	if ending_shown:
		if event is InputEventMouseButton and event.pressed:
			get_tree().quit()

func _on_body_entered(body):
	if body is CharacterBody3D:
		ending_shown = true

		if end_panel:
			end_panel.visible = true
