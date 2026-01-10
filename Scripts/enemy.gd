extends CharacterBody2D

@onready var animated_sprite_2d: AnimatedSprite2D = $AnimatedSprite2D
@onready var ray_cast_left: RayCast2D = $RayCastLeft
@onready var ray_cast_right: RayCast2D = $RayCastRight

const SPEED = 150.0
var direction = 1
var gravity = ProjectSettings.get_setting("physics/2d/default_gravity")

func _physics_process(delta: float) -> void:
	if !visible:
		return
	
	if not is_on_floor():
		velocity.y += gravity * delta
	
	if ray_cast_left.is_colliding():
		direction = -1
	if ray_cast_right.is_colliding():
		direction = 1

	# Flip the Sprite
	if direction > 0:
		animated_sprite_2d.flip_h = true
	elif direction < 0:
		animated_sprite_2d.flip_h = false

	if direction:
		velocity.x = direction * SPEED
	else:
		velocity.x = move_toward(velocity.x, 0, SPEED)
		
	# Play animations
	if direction == 0:
		animated_sprite_2d.play("Idle")
	else:
		animated_sprite_2d.play("Walking")

	move_and_slide()
