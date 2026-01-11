extends Node2D

@onready var enemy: CharacterBody2D = $Enemy
@onready var color_rect: ColorRect = $ColorRect
@onready var notepad: Sprite2D = $Notepad
@onready var player: CharacterBody2D = $player
@onready var door_1: Node2D = $Node/Door1
@onready var color_rect_door: ColorRect = $Node/Door1/ColorRect
@onready var fade_rect: ColorRect = $FadeRect
@onready var door_sound: AudioStreamPlayer2D = $DoorSound

var player_spawn_pos_x = [-621, -428, -117, 138] # Worldspawn, door1, door2, door3


func _ready() -> void:
	player.position.x = player_spawn_pos_x[Global.player_spawn_index]
	if Global.player_spawn_index != 0:
		door_sound.play()
	enemy.visible = false


func _on_door_2_numpad_door_tried() -> void:
	if Global.final_door_open and notepad.visible == false:
		var tween = get_tree().create_tween()
		tween.tween_property(fade_rect, "modulate:a", 1, 1)
		return
		
	print(Global.can_know_code)
	#if Global.can_know_code == false:
		#return # "Ich weiß den Code nicht"
	#else:
	color_rect.visible = !color_rect.visible
	player.visible = !player.visible
	notepad.visible = !notepad.visible
	door_1.visible = !door_1.visible


func _on_notepad_correct_code() -> void:
	color_rect_door.visible = true
	Global.final_door_open = true
	

func _on_trigger_enemy_body_entered(body: Node2D) -> void:
	if !Global.is_enemy_dead:
		enemy.visible = true
