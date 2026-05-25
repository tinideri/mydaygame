extends CharacterBody3D

@onready var anim = $AnimationPlayer

@export var speed := 5.0

func _physics_process(_delta):
 var direction = Vector3.ZERO

 if Input.is_action_pressed("move_forward"):
  direction.z -= 1
 if Input.is_action_pressed("move_back"):
  direction.z += 1
 if Input.is_action_pressed("move_left"):
  direction.x -= 1
 if Input.is_action_pressed("move_right"):
  direction.x += 1

 direction = direction.normalized()

 velocity.x = direction.x * speed
 velocity.z = direction.z * speed

 move_and_slide()

 if direction != Vector3.ZERO:
  anim.play("root_armature_student|anim_walk")
