extends Node3D

@export var task_manager: CanvasLayer
@export var task5_label: Label

@onready var area: Area3D = $Area3D

var changing_scene := false
var unlocked := false

func _ready():
	area.body_entered.connect(_on_body_entered)

	if task5_label:
		task5_label.visible = false

func unlock_task5():
	unlocked = true

	if task5_label:
		task5_label.visible = true

func _on_body_entered(body):
	if changing_scene:
		return

	if not unlocked:
		return

	if body is CharacterBody3D:
		changing_scene = true
		call_deferred("go_to_next_scene")

func go_to_next_scene():
	get_tree().change_scene_to_file("res://part2.tscn")
