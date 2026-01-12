extends CharacterBody2D


const SPEED = 7000
var last_direction := Vector2(1, 0)
@onready var body = $"body/body anim"
@onready var ears = $"floppers/ears anim"

func _physics_process(delta: float) -> void:
	# Get the input direction and handle the movement/deceleration.
	
	var direction := Input.get_vector("ui_left", "ui_right", "ui_up", "ui_down")
	if direction:
		velocity.x = direction.x * SPEED * delta
		velocity.y = direction.y * SPEED * delta
	else:
		velocity.x = move_toward(velocity.x, 0, SPEED)
		velocity.y = move_toward(velocity.y, 0, SPEED)
	
	# animations
	# left/downleft
	if velocity.x < 0 && !velocity.y < 0:
		body.play("left")
		last_direction = Vector2(-1, 0)
		ears.play("ears_left")
	# upleft
	elif velocity.x < 0 && velocity.y < 0:
		body.play("upleft")
		last_direction = Vector2(-1, -1)
		ears.play("ears_upleft")
		
	# right/downright
	elif velocity.x > 0 && !velocity.y < 0:
		body.play("right")
		last_direction = Vector2(1, 0)
		ears.play("ears_right")
	# upright
	elif velocity.x > 0 && velocity.y < 0:
		body.play("upright")
		last_direction = Vector2(1, -1)
		ears.play("ears_upright")
	# down
	elif velocity.x == 0 && velocity.y > 0:
		if last_direction.x == -1:
			body.play("left")
			ears.play("ears_left")
		elif last_direction.x == 1:
			body.play("right")
			ears.play("ears_right")
		last_direction.y = 0
		
	# up
	elif velocity.x == 0 && velocity.y < 0:
		if last_direction.x == -1:
			body.play("upleft")
			ears.play("ears_upleft")
		elif last_direction.x == 1:
			body.play("upright")
			ears.play("ears_upright")
		last_direction.y = -1
		
	# stop
	elif velocity.x == 0:
		body.stop()
		if last_direction == Vector2(-1, 0):
			body.play("left_idle")
			ears.queue("ears_left_idle")
		elif last_direction == Vector2(1, 0):
			body.play("right_idle")
			ears.queue("ears_right_idle")
		elif last_direction == Vector2(-1, -1):
			body.play("upleft_idle")
			ears.queue("ears_upleft_idle")
		elif last_direction == Vector2(1, -1):
			body.play("upright_idle")
			ears.queue("ears_upright_idle")
		
	
	if body.is_playing() == false:
		if last_direction == Vector2(-1, 0):
			body.play("left_idle")
		elif last_direction == Vector2(1, 0):
			body.play("right_idle")
		elif last_direction == Vector2(-1, -1):
			body.play("upleft_idle")
		elif last_direction == Vector2(1, -1):
			body.play("upright_idle")

	move_and_slide()
