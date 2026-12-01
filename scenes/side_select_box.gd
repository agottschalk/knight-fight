extends VBoxContainer

@export var player_num: int
@export var left_col: VBoxContainer
@export var center_col: VBoxContainer
@export var right_col: VBoxContainer

@onready var status := $Status

var player_ready := false

signal ready_selected


func _process(_delta: float) -> void:
	if player_ready:
		status.text = "Ready"
	else:
		status.text = " "


func _physics_process(_delta: float) -> void:
	if player_ready:
		if Input.is_action_just_pressed("p%s_guard" % player_num):
			player_ready = false
			reparent(center_col, false)
	else:
		var stick = Input.get_axis("p%s_left" % player_num, "p%s_right" % player_num)
		if stick > 0:
			reparent(right_col, false)
		elif stick < 0:
			reparent(left_col, false)
		
		if Input.is_action_just_pressed("p%s_attack" % player_num):
			ready_selected.emit()
	
