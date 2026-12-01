extends VBoxContainer

signal settings_clicked
signal start_clicked


func _ready() -> void:
	$Buttons/Start.grab_focus()


func _on_settings_button_up() -> void:
	visible = false
	settings_clicked.emit()


func _on_start_button_up() -> void:
	visible = false
	start_clicked.emit()
