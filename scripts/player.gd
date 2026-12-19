extends CharacterBody2D

@onready var sprite = $AnimatedSprite2D
@onready var jump_sound: AudioStreamPlayer2D = $JumpSound

const SPEED = 300.0
const JUMP_VELOCITY = -400.0
const CRATE_SCENE = preload("res://scenes/crate.tscn")
var killed = false
var casting = false
var cast_key_was_pressed = false

func setKilled():
	killed = true

func spawn_crate() -> void:
	var crate = CRATE_SCENE.instantiate()
	var offset = Vector2(40, 0) if not sprite.flip_h else Vector2(-40, 0)
	crate.position = global_position + offset
	get_parent().add_child(crate)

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

	# Handle cast (key T): spawn a crate in front of the player
	var cast_pressed := Input.is_key_pressed(KEY_T)
	if cast_pressed and not cast_key_was_pressed and not casting:
		casting = true
		sprite.play("cast")
		spawn_crate()
	cast_key_was_pressed = cast_pressed

	if casting:
		velocity.x = move_toward(velocity.x, 0, SPEED)
		move_and_slide()
		if not sprite.is_playing():
			casting = false
		# Still push crates while casting
		for i in get_slide_collision_count():
			var collision := get_slide_collision(i)
			var collider := collision.get_collider()
			if collider is RigidBody2D:
				var push_direction := -collision.get_normal()
				collider.apply_central_impulse(push_direction * SPEED * 0.5)
		return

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

	# Push RigidBody2D objects (crates) on collision
	for i in get_slide_collision_count():
		var collision := get_slide_collision(i)
		var collider := collision.get_collider()
		if collider is RigidBody2D:
			var push_direction := -collision.get_normal()
			collider.apply_central_impulse(push_direction * SPEED * 0.5)
