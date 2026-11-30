extends VBoxContainer

signal settings_clicked

func _on_settings_button_up() -> void:
	settings_clicked.emit()
