extends Node2D

@export var room_target : String

@onready var pop_up: Node2D = $PopUp
@onready var label: Label = $PopUp/Label

var is_colliding_with_door = false
signal BrokenDoorTried
signal ClassroomDoorTried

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
		get_tree().change_scene_to_file(room_target)


func _on_area_2d_body_entered(body: Node2D) -> void:
	pop_up.visible = true
	is_colliding_with_door = true
	
	
			
func _on_area_2d_body_exited(body: Node2D) -> void:
	pop_up.visible = false
	is_colliding_with_door = false
