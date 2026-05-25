extends CharacterBody3D

@export var speed := 5.0
@export var mouse_sensitivity := 0.0015

@onready var anim = $student/AnimationPlayer
@onready var camera_pivot: Node3D = $CameraPivot

var rotation_y := 0.0
var rotation_x := 0.0

func _ready():
	Input.set_mouse_mode(Input.MOUSE_MODE_CAPTURED)

func _input(event):
	if event is InputEventMouseMotion:
		rotation_y -= event.relative.x * mouse_sensitivity
		rotation_x -= event.relative.y * mouse_sensitivity

		rotation_x = clamp(rotation_x, deg_to_rad(-20), deg_to_rad(25))

		rotation.y = rotation_y
		camera_pivot.rotation.x = rotation_x

func _physics_process(_delta):
	var direction = Vector3.ZERO

	if Input.is_action_pressed("move_forward"):
		direction -= transform.basis.z
	if Input.is_action_pressed("move_back"):
		direction += transform.basis.z
	if Input.is_action_pressed("move_left"):
		direction -= transform.basis.x
	if Input.is_action_pressed("move_right"):
		direction += transform.basis.x

	direction = direction.normalized()

	velocity.x = direction.x * speed
	velocity.z = direction.z * speed

	move_and_slide()

	if direction != Vector3.ZERO:
		if anim.current_animation != "root_armature_student|anim_walk":
			anim.play("root_armature_student|anim_walk")
