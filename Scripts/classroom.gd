extends Node2D

@onready var crowbar: Sprite2D = $Crowbar
@onready var enemy: CharacterBody2D = $Enemy
@onready var player: CharacterBody2D = $player
@onready var door_sound: AudioStreamPlayer2D = $DoorSound
@onready var break_sound: AudioStreamPlayer2D = $BreakSound

var is_colliding_with_crowbar = false


func _ready() -> void:
	door_sound.play()
	enemy.visible = false
	Global.is_in_classroom = true
	if Global.has_crowbar:
		crowbar.queue_free()


func _physics_process(delta: float) -> void:
	if Input.is_action_just_pressed("interact") and is_colliding_with_crowbar:
		player.pickup()
		Global.has_crowbar = true
		crowbar.queue_free()


func _on_area_crowbar_body_entered(body: Node2D) -> void:
	is_colliding_with_crowbar = true


func _on_area_crowbar_body_exited(body: Node2D) -> void:
	is_colliding_with_crowbar = false


func _on_door_classroom_door_tried() -> void:
	pass # "Ich kann nicht rausgehen, da ist das Monster"


func _on_trigger_enemy_body_entered(body: Node2D) -> void:
	if Global.has_crowbar and !Global.is_enemy_dead:
		if enemy.visible == false:
			break_sound.play()
		await get_tree().create_timer(0.7).timeout
		enemy.visible = true
		
	# door breaking sound
