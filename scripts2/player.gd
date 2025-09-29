extends CharacterBody2D

const SPEED = 100
const JUMP_VELOCITY = -200
const GRAVITY = 500

var current_dir = "none"
var was_on_floor := false

# Audio nodes (make sure these exist as children of Player)
@onready var jump_sound: AudioStreamPlayer2D = $JumpSound
@onready var thud_sound: AudioStreamPlayer2D = $ThudSound

func _ready():
	$AnimatedSprite2D.play("idle")

func _physics_process(delta):
	apply_gravity(delta)
	player_movement(delta)
	move_and_slide()

	# Landing detection
	if not was_on_floor and is_on_floor():
		print("Landed!")   # debug
		if thud_sound.stream:
			thud_sound.play()
	was_on_floor = is_on_floor()

func apply_gravity(delta):
	if not is_on_floor():
		velocity.y += GRAVITY * delta

func player_movement(_delta):
	var input_vec = Vector2(
		int(Input.is_action_pressed("ui_right")) - int(Input.is_action_pressed("ui_left")),
		0
	)

	# Jump
	if Input.is_action_just_pressed("ui_accept") and is_on_floor():
		velocity.y = JUMP_VELOCITY
		if jump_sound.stream:
			jump_sound.play()

	# Horizontal movement
	if input_vec.length() > 0:
		input_vec = input_vec.normalized()
		velocity.x = input_vec.x * SPEED

		if input_vec.x > 0:
			current_dir = "right"
		elif input_vec.x < 0:
			current_dir = "left"

		play_anim(1)
	else:
		velocity.x = 0
		play_anim(0)

func play_anim(movement):
	var anim = $AnimatedSprite2D

	if current_dir == "right":
		anim.flip_h = false
		anim.play("side_walk" if movement == 1 else "side_idle")
	elif current_dir == "left":
		anim.flip_h = true
		anim.play("side_walk" if movement == 1 else "side_idle")

	# Climbing animations override horizontal
	if Input.is_action_pressed("ui_up"):
		anim.play("climb_up")
	elif Input.is_action_pressed("ui_down"):
		anim.play("climb_down")
