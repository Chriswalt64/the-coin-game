extends CharacterBody2D


const SPEED = 300.0
const JUMP_VELOCITY = -400.0

var middle_of_screen = 540

func _ready():
	pass

func _physics_process(delta):

	# Handle jump.
	if Input.is_action_just_pressed("ui_accept") and is_on_floor():
		velocity.y = JUMP_VELOCITY
		
	if position.y == middle_of_screen:
		velocity.y = 0
		position.y = 50
	move_and_slide()
