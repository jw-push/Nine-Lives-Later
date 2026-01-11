extends Node2D

@export var room_target : String
@export var door_id : int

@onready var pop_up: Node2D = $PopUp
@onready var label: Label = $PopUp/Label
@onready var collision_shape_2d: CollisionShape2D = $Area2D/CollisionShape2D
@onready var area_2d: Area2D = $Area2D

var is_colliding_with_door = false
signal BrokenDoorTried
signal ClassroomDoorTried
signal NumpadDoorTried

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pop_up.visible = false


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if Input.is_action_just_pressed("interact") and is_colliding_with_door:
		print("interacted")
		if !room_target: # Door baricaded
			emit_signal("BrokenDoorTried")
			print("no scene to switch to")
			return
		if Global.is_in_classroom and !Global.has_crowbar:
			emit_signal("ClassroomDoorTried")
			return
		if door_id == 1:
			emit_signal("NumpadDoorTried")
			print("door tried")
			return
		if door_id == 2 and !Global.has_crowbar:
			return
		if door_id == 4:
			if !Global.is_enemy_dead:
				return
				#area_2d.position.y += 100
				
			else:
				area_2d.position.y -= 100
			Global.player_spawn_index = 3
		if door_id == 5:
			Global.player_spawn_index = 2
		
	
		get_tree().change_scene_to_file(room_target)


func _on_area_2d_body_entered(body: Node2D) -> void:
	pop_up.visible = true
	is_colliding_with_door = true
	
	
func _on_area_2d_body_exited(body: Node2D) -> void:
	pop_up.visible = false
	is_colliding_with_door = false
