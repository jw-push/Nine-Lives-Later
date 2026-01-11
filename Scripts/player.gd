extends CharacterBody2D

@export var border_rect : TextureRect

@onready var animated_sprite: AnimatedSprite2D = %sprite
@onready var player_camera: Camera2D = $player_camera
@onready var cooldown_timer: Timer = $Cooldown
@onready var ray_cast_left: Area2D = $sprite/RayCastLeft
@onready var ray_cast_right: Area2D = $sprite/RayCastRight
@onready var deathscreen: Control = $Deathscreen
@onready var steps_sound: AudioStreamPlayer2D = $StepsSound
@onready var attack_sound: AudioStreamPlayer2D = $AttackSound

const SPEED = 250.0
const JUMP_VELOCITY = -400.0
var is_attacking = false
# hp in global
enum States {Idle, Walking, Attack, Death, Pickup}
var state = States.Idle
var on_cooldown = false
var direction
var old_direction
var colliding_right = false
var colliding_left = false
# Get the gravity from the project settings to be synced with RigidBody nodes.
var gravity = ProjectSettings.get_setting("physics/2d/default_gravity")

func _ready() -> void:
	player_camera.border_rect = border_rect
	player_camera.update_limits()

func _physics_process(delta):
	if visible == false:
		return
	
	if Global.is_player_dead:
		if !animated_sprite.is_playing() and deathscreen.modulate.a == 0:
			var tween = get_tree().create_tween()
			tween.tween_property(deathscreen, "modulate:a", 1, 1)
		return
	
	if Global.player_hp == 0:
		#change_state(States.Death)
		animated_sprite.play("Death")
		Global.is_player_dead = true
		return
		
	
	if not is_on_floor():
		velocity.y += gravity * delta
	
	# Get the input direction: -1, 0, 1
	direction = Input.get_axis("move_left", "move_right")
	
	# Flip the Sprite
	if direction > 0:
		animated_sprite.flip_h = false
	elif direction < 0:
		animated_sprite.flip_h = true
		
	# Handle attack.
	if Input.is_action_just_pressed("attack") and Global.has_crowbar:
		change_state(States.Attack)
		if direction < 0 and colliding_left:
			Global.enemy_hp -= 1
			attack_sound.play()
			print(Global.enemy_hp)
		if direction > 0 and colliding_right:
			Global.enemy_hp -= 1
			attack_sound.play()
			print(Global.enemy_hp)
	
	# Play animations
	if is_on_floor():
		if direction == 0:
			change_state(States.Idle)
		else:
			change_state(States.Walking)

	# Apply movement
	if direction:
		velocity.x = direction * SPEED
	else:
		velocity.x = move_toward(velocity.x, 0, SPEED)
		


	move_and_slide()
	
func change_state(new_state):
	if state == States.Attack and animated_sprite.is_playing():
		direction = 0
		return
	if state == States.Pickup and animated_sprite.is_playing():
		return
	if state == States.Death and animated_sprite.is_playing():
		return
	state = new_state
	match state:
		States.Idle:
			animated_sprite.play("Idle")
			if steps_sound.playing:
				steps_sound.stop()
		States.Walking:
			animated_sprite.play("Walking")
			if !steps_sound.playing:
				steps_sound.play()
		States.Attack:
			animated_sprite.play("Attack")
			if steps_sound.playing:
				steps_sound.stop()
		States.Pickup:
			animated_sprite.play("PickUp")
			if steps_sound.playing:
				steps_sound.stop()
		States.Pickup:
			animated_sprite.play("Death")
			if steps_sound.playing:
				steps_sound.stop()
	
func pickup():
	change_state(States.Pickup)

func _on_cooldown_timeout() -> void:
	on_cooldown = false
	
func switch_camera():
	player_camera.enabled = !player_camera.enabled


func _on_ray_cast_left_body_entered(body: Node2D) -> void:
	print("colliding left")
	colliding_left = true


func _on_ray_cast_left_body_exited(body: Node2D) -> void:
	print("colliding not left")
	colliding_left = false


func _on_ray_cast_right_body_entered(body: Node2D) -> void:
	print("colliding right")
	colliding_right = true


func _on_ray_cast_right_body_exited(body: Node2D) -> void:
	print("colliding not right")
	colliding_right = false


func _on_yes_btn_pressed() -> void:
	Global.reset()
	get_tree().change_scene_to_file("res://Scenes/hallway.tscn")


func _on_no_btn_pressed() -> void:
	get_tree().quit()
