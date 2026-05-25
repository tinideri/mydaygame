extends CharacterBody3D

@export var forward_speed := 4.0
@export var lane_change_speed := 8.0
@export var start_panel: Control
@export var finish_panel: Control

var lanes = [-1.565, 0.006, 1.565]

var current_lane := 1
var target_x := 0.006
var game_started := false
var finished := false

func _ready():
	target_x = lanes[current_lane]

	if start_panel:
		start_panel.visible = true

	if finish_panel:
		finish_panel.visible = false

func _input(event):
	if event is InputEventMouseButton and event.pressed:
		if not game_started:
			game_started = true

			if start_panel:
				start_panel.visible = false

		elif finished:
			get_tree().change_scene_to_file("res://part3.tscn")

func _physics_process(delta):
	if not game_started or finished:
		velocity = Vector3.ZERO
		return

	if Input.is_action_just_pressed("move_left"):
		current_lane -= 1
		current_lane = clamp(current_lane, 0, 2)
		target_x = lanes[current_lane]

	if Input.is_action_just_pressed("move_right"):
		current_lane += 1
		current_lane = clamp(current_lane, 0, 2)
		target_x = lanes[current_lane]

	global_position.x = move_toward(
		global_position.x,
		target_x,
		lane_change_speed * delta
	)

	velocity.x = 0
	velocity.z = forward_speed

	move_and_slide()

	if global_position.z >= 96:
		finished = true
		velocity = Vector3.ZERO

		if finish_panel:
			finish_panel.visible = true

		return

	for i in range(get_slide_collision_count()):
		var collision = get_slide_collision(i)

		if collision:
			get_tree().reload_current_scene()
