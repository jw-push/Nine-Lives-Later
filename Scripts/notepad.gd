extends Sprite2D

@onready var code_label: Label = $CodeLabel
@onready var num_blocker: ColorRect = $NumBlocker

const CODE = [3, 1, 4]
var input_code = []
var i = 0

signal CorrectCode

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	code_label.text = ""


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

func check_code():
	code_label.text += str(input_code[i])
	i += 1
	
	if len(input_code) != len(CODE):
		return
		
	if input_code != CODE:
		code_label.add_theme_color_override("font_color", Color.RED)
		code_label.text = "WRONG"
		num_blocker.visible = true
		await get_tree().create_timer(1).timeout
		code_label.remove_theme_color_override("font_color")
		code_label.text = ""
		num_blocker.visible = false
		input_code = []
		i = 0
		
	if input_code == CODE:
		code_label.add_theme_color_override("font_color", Color.GREEN)
		num_blocker.visible = true
		emit_signal("CorrectCode")
		
	
func _on_button_1_pressed() -> void:
	input_code.push_back(1)
	check_code()

func _on_button_2_pressed() -> void:
	input_code.push_back(2)
	check_code()

func _on_button_3_pressed() -> void:
	input_code.push_back(3)
	check_code()

func _on_button_4_pressed() -> void:
	input_code.push_back(4)
	check_code()

func _on_button_5_pressed() -> void:
	input_code.push_back(5)
	check_code()

func _on_button_6_pressed() -> void:
	input_code.push_back(6)
	check_code()

func _on_button_7_pressed() -> void:
	input_code.push_back(7)
	check_code()

func _on_button_8_pressed() -> void:
	input_code.push_back(8)
	check_code()

func _on_button_9_pressed() -> void:
	input_code.push_back(9)
	check_code()

func _on_button_10_pressed() -> void:
	input_code.push_back(0)
	check_code()
