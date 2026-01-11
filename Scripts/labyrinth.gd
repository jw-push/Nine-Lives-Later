extends Node2D

@onready var number_1: Label = $Holes/ColorRect/Number1
@onready var number_2: Label = $Holes/ColorRect/Number2
@onready var number_3: Label = $Holes/ColorRect/Number3
@onready var player: CharacterBody2D = $player
@onready var color_rect: Sprite2D = $Holes/ColorRect
@onready var hole_sprite: Sprite2D = $Holes/HoleSprite
@onready var hole_camera: Camera2D = $Holes/HoleCamera
@onready var door_sound: AudioStreamPlayer2D = $DoorSound

var looking_thru_hole = false
var colliding_hole_1 = false
var colliding_hole_2 = false
var colliding_hole_3 = false
var number_1_pos
var number_2_pos
var number_3_pos
var wall_pos

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	door_sound.play()
	wall_pos = color_rect.position
	print(wall_pos)


# Called every frame. 'delta' is twallhe elapsed time since the previous frame.
func _process(delta: float) -> void:
	if Input.is_action_just_pressed("interact"):
		if colliding_hole_1:
			number_1.visible = !number_1.visible
			change_visibility()
		elif colliding_hole_2:
			number_2.visible = !number_2.visible
			change_visibility()
		elif colliding_hole_3:
			number_3.visible = !number_3.visible
			change_visibility()
	
	if InputEventMouseMotion and looking_thru_hole:
		if number_1.visible:
			color_rect.position = get_local_mouse_position() * 0.4 + Vector2(100, 60)
		if number_2.visible:
			color_rect.position = get_local_mouse_position() * 0.4 + Vector2(100, 60)
		if number_3.visible:
			color_rect.position = get_local_mouse_position() * 0.4 + Vector2(100, 60)

func change_visibility():
	Input.warp_mouse(Vector2(1300, 700))
	looking_thru_hole = !looking_thru_hole
	player.switch_camera()
	color_rect.visible = !color_rect.visible
	player.visible = !player.visible
	hole_sprite.visible = !hole_sprite.visible
	hole_camera.enabled = !hole_camera.enabled
	reset_positions()

func reset_positions():
	color_rect.position = wall_pos
	
func _on_hole_1_body_entered(body: Node2D) -> void:
	colliding_hole_1 = true


func _on_hole_1_body_exited(body: Node2D) -> void:
	colliding_hole_1 = false


func _on_hole_2_body_entered(body: Node2D) -> void:
	colliding_hole_2 = true


func _on_hole_2_body_exited(body: Node2D) -> void:
	colliding_hole_2 = false


func _on_hole_3_body_entered(body: Node2D) -> void:
	colliding_hole_3 = true


func _on_hole_3_body_exited(body: Node2D) -> void:
	colliding_hole_3 = false


func _on_code_trigger_body_entered(body: Node2D) -> void:
	Global.can_know_code = true
