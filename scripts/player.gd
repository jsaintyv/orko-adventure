extends CharacterBody2D

@onready var sprite = $AnimatedSprite2D
@onready var jump_sound: AudioStreamPlayer2D = $JumpSound

const SPEED = 300.0
const JUMP_VELOCITY = -400.0
var killed = false

func setKilled():
	killed = true

func _physics_process(delta: float) -> void:
	if killed:
		velocity = Vector2.ZERO
		sprite.play("dead")
		move_and_slide()
		return

	# Add the gravity.
	if not is_on_floor():
		velocity += get_gravity() * delta

	# Handle jump.
	if Input.is_action_just_pressed("ui_accept") and is_on_floor():
		velocity.y = JUMP_VELOCITY
		jump_sound.play()
		

	# Get the input direction and handle the movement/deceleration.
	# As good practice, you should replace UI actions with custom gameplay actions.	
	var direction := Input.get_axis("ui_left", "ui_right")	
	if direction < 0:
		sprite.flip_h = true
		sprite.animation = "walk"
	elif direction > 0:
		sprite.flip_h = false
		sprite.animation = "walk"
	else:
		sprite.animation = "idle"
	
	if not is_on_floor():
		sprite.animation = "jump"
	
	if direction:
		velocity.x = direction * SPEED
	else:
		velocity.x = move_toward(velocity.x, 0, SPEED)

	move_and_slide()
