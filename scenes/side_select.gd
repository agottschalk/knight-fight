extends VBoxContainer


@onready var p1_box := $HBoxContainer/CenterColumn/P1Box
@onready var p2_box := $HBoxContainer/CenterColumn/P2Box
@onready var left_col := $HBoxContainer/LeftColumn
@onready var center_col := $HBoxContainer/CenterColumn
@onready var right_col := $HBoxContainer/RightColumn


func _process(_delta: float) -> void:
	var p1_stick = Input.get_axis(&"p1_left", &"p1_right")
	if p1_stick > 0:
		p1_box.reparent(right_col, false)
	elif p1_stick < 0:
		p1_box.reparent(left_col, false)
	
	var p2_stick = Input.get_axis(&"p2_left", &"p2_right")
	if p2_stick > 0:
		p2_box.reparent(right_col, false)
	elif p2_stick < 0:
		p2_box.reparent(left_col, false)
