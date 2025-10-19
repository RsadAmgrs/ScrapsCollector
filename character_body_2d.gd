extends CharacterBody2D


const SPEED = 225.0
const JUMP_VELOCITY = -650.0
#min 350
#max 450?

func _physics_process(delta: float) -> void:
	# Add the gravity.
	if not is_on_floor():
		velocity += get_gravity() * delta

	# Handle jump.
	if Input.is_action_just_released("Jump") and velocity.y < 0:
		velocity = get_gravity() * 0
		#velocity.y = JUMP_VELOCITY
		#velocity.y = JUMP_VELOCITY /4
	if Input.is_action_just_pressed("Jump") and is_on_floor():
		#velocity = get_gravity() / 4
		velocity = get_gravity() * 0.75
		velocity.y = JUMP_VELOCITY / 2

	# Get the input direction and handle the movement/deceleration.
	# As good practice, you should replace UI actions with custom gameplay actions.
	var direction := Input.get_axis("Left", "Right")
	if direction:
		velocity.x = direction * SPEED
	else:
		velocity.x = move_toward(velocity.x, 0, SPEED)

	move_and_slide()
