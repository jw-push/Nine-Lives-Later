class_name Enemy extends CharacterBody2D

@onready var animated_sprite_2d: AnimatedSprite2D = $AnimatedSprite2D
@onready var ray_cast_left: RayCast2D = $RayCastLeft
@onready var ray_cast_right: RayCast2D = $RayCastRight
@onready var cooldown: Timer = $Cooldown
@onready var bite_sound: AudioStreamPlayer2D = $BiteSound

const SPEED = 150.0
var direction = 1
var gravity = ProjectSettings.get_setting("physics/2d/default_gravity")
# hp in global
enum States {Idle, Walking, Attack, Death}
var state = States.Idle
var old_direction = 1
var attack_on_cooldown = false

func _physics_process(delta: float) -> void:
	if !visible:
		return
	
	if Global.is_enemy_dead:
		return
	
	if Global.enemy_hp == 0 and Global.is_enemy_dead == false:
		Global.is_enemy_dead = true
		animated_sprite_2d.stop()
		print("play death")
		animated_sprite_2d.play("Death")
		#change_state(States.Death)
		return
		
				
	if not is_on_floor():
		velocity.y += gravity * delta
	
	if ray_cast_left.is_colliding():
		direction = -1
		change_state(States.Attack)
	if ray_cast_right.is_colliding():
		direction = 1
		change_state(States.Attack)
	if !ray_cast_left.is_colliding() and !ray_cast_right.is_colliding():
		change_state(States.Walking)

	# Flip the Sprite
	if direction > 0:
		animated_sprite_2d.flip_h = false
	elif direction < 0:
		animated_sprite_2d.flip_h = true

	if direction:
		velocity.x = direction * SPEED
	else:
		velocity.x = move_toward(velocity.x, 0, SPEED)
		

	change_state(States.Walking)
	

	move_and_slide()

func change_state(new_state):
	
	if state == States.Attack and animated_sprite_2d.is_playing():
		if direction != 0:
			old_direction = direction
		direction = 0
		return
	if state == States.Death and animated_sprite_2d.is_playing():
		direction = 0
		return
	state = new_state
	match state:
		States.Idle:
			animated_sprite_2d.play("Idle")
		States.Walking:
			direction = old_direction
			animated_sprite_2d.play("Walking")
		States.Attack:
			if cooldown.is_stopped():
				print(Global.player_hp)
				animated_sprite_2d.play("Attack")
				if !bite_sound.playing:
					bite_sound.play()
				Global.player_hp -= 1
				cooldown.start()
		States.Death:
			pass
			#animated_sprite_2d.stop()
			#print("play death")
			#animated_sprite_2d.play("Death")
