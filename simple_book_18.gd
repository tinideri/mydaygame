extends Node3D

@export var task_label: Label
@export var press_e_label: Label
@export var objects_to_take: Array[Node3D]
@export var task_manager: CanvasLayer

@onready var area: Area3D = $Area3D
@onready var arrow: Node3D = $Arrow4

var player_near := false

func _ready():
	if press_e_label:
		press_e_label.visible = false

	area.body_entered.connect(_on_body_entered)
	area.body_exited.connect(_on_body_exited)

func _process(_delta):
	if player_near and Input.is_action_just_pressed("interact"):
		take_objects()

func take_objects():
	if task_label:
		task_label.visible = false

	if press_e_label:
		press_e_label.visible = false

	if arrow:
		arrow.visible = false

	for obj in objects_to_take:
		if obj:
			obj.queue_free()

	if task_manager:
		task_manager.complete_task()

	queue_free()

func _on_body_entered(body):
	if body is CharacterBody3D:
		player_near = true

		if press_e_label:
			press_e_label.text = "Press E"
			press_e_label.visible = true

func _on_body_exited(body):
	if body is CharacterBody3D:
		player_near = false

		if press_e_label:
			press_e_label.visible = false
