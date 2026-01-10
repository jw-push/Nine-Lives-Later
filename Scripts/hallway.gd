extends Node2D
@onready var enemy: CharacterBody2D = $Enemy

func _ready() -> void:
	enemy.visible = false

func _on_door_2_broken_door_tried() -> void:
	if !Global.is_enemy_dead:
		enemy.visible = true
