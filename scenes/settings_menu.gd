extends VBoxContainer


signal back_clicked


func _on_back_btn_button_up() -> void:
	visible = false
	back_clicked.emit()


func _on_first_to_value_changed(value: float) -> void:
	GameSettings.match_first_to = value
