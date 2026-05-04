extends CharacterBody2D

const SPEED = 300.0
const JUMP_VELOCITY = -500.0
const CROUCH_SPEED = 150.0
const GRAVITY = 1200.0

var is_crouching = false

@onready var sprite = $Sprite2D
@onready var collision_shape = $CollisionShape2D

func _physics_process(delta):
	# Gravity
	if not is_on_floor():
		velocity.y += GRAVITY * delta

	# Crouch
	is_crouching = Input.is_action_pressed("crouch") and is_on_floor()
	
	if is_crouching:
		sprite.scale.y = 0.6
		sprite.position.y = 10
	else:
		sprite.scale.y = 1.0
		sprite.position.y = 0

	# Horizontal movement
	var direction = 0
	if Input.is_action_pressed("move_right"):
		direction = 1
	elif Input.is_action_pressed("move_left"):
		direction = -1

	var current_speed = CROUCH_SPEED if is_crouching else SPEED
	
	if direction != 0:
		velocity.x = direction * current_speed
		sprite.flip_h = direction < 0
	else:
		velocity.x = move_toward(velocity.x, 0, current_speed)

	# Jump
	if Input.is_action_just_pressed("jump") and is_on_floor() and not is_crouching:
		velocity.y = JUMP_VELOCITY

	move_and_slide()
