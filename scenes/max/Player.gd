class_name Player extends CharacterBody2D

@export var MOVE_ACCELERATION: float = 600
@export var MAX_SPEED: float = 500
@export var JUMP_VELOCITY: float = 1600
@export var GRAVITY: float = 2000
@export var GRAVITY_MULTIPLIER: float = 3

@onready var animation: AnimatedSprite2D = $AnimatedSprite2D

func _physics_process(delta: float) -> void:
	
	# Poll input
	var movement_input: float = Input.get_axis("move_left", "move_right")
	var jump_input: bool = Input.is_action_just_pressed("jump") and  is_on_floor()
	
	# Add velocity to character
	velocity.x = movement_input * minf(abs(velocity.x + (movement_input * MOVE_ACCELERATION * delta)), MAX_SPEED)
	
	if jump_input:
		velocity.y -= JUMP_VELOCITY
	var current_gravity: float = GRAVITY if (velocity.y <= -0.1) else GRAVITY * GRAVITY_MULTIPLIER
	velocity.y += current_gravity * delta
	
	_update_animation(jump_input)
	
	move_and_slide()

func _update_animation(is_jumping: bool) -> void:
	
	animation.flip_h = (velocity.x < 0)
	
	if is_jumping:
		animation.play("jump")
	elif velocity.x != 0 and is_on_floor():
		animation.play("walk")
	elif is_on_floor():
		animation.play("idle")
