extends VBoxContainer


@onready var p1_box := $HBoxContainer/CenterColumn/P1Box
@onready var p2_box := $HBoxContainer/CenterColumn/P2Box
@onready var p1_status := $HBoxContainer/CenterColumn/P1Box/Status
@onready var p2_status := $HBoxContainer/CenterColumn/P2Box/Status
@onready var left_col := $HBoxContainer/LeftColumn
@onready var center_col := $HBoxContainer/CenterColumn
@onready var right_col := $HBoxContainer/RightColumn
@onready var start_btn := $StartMatchBtn


func _physics_process(_delta: float) -> void:
	if p1_box.player_ready and p2_box.player_ready:
		start_btn.disabled = false
		start_btn.grab_focus()
	else:
		start_btn.disabled = true


func _on_start_match_btn_button_up() -> void:
	get_tree().change_scene_to_file("res://scenes/knight_fight_sm.tscn")


func _on_p_1_box_ready_selected() -> void:
	if not (p1_box.get_parent_control() == center_col \
			or p1_box.get_parent_control() == p2_box.get_parent_control()):
		p1_box.player_ready = true


func _on_p_2_box_ready_selected() -> void:
	if not (p2_box.get_parent_control() == center_col \
			or p1_box.get_parent_control() == p2_box.get_parent_control()):
		p2_box.player_ready = true
