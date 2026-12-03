extends Node

var has_crowbar = false
var was_enemy_spawned = false
var is_enemy_dead = false
var is_player_dead = false
var is_in_classroom = false
var enemy_hp = 3
var player_hp = 6
var can_know_code = false
var player_spawn_index = 0
var final_door_open = false

func reset():
	has_crowbar = false
	was_enemy_spawned = false
	is_enemy_dead = false
	is_player_dead = false
	is_in_classroom = false
	enemy_hp = 3
	player_hp = 6
	can_know_code = false
	player_spawn_index = 0
	final_door_open = false
