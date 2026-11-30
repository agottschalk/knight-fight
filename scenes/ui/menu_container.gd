extends CenterContainer

@onready var title_card_menu := $TitleCardAndMenu
@onready var settings_menu := $SettingsMenu

func _ready() -> void:
	title_card_menu.visible = true
	settings_menu.visible = false


func _on_title_card_and_menu_settings_clicked() -> void:
	title_card_menu.visible = false
	settings_menu.visible = true


func _on_settings_menu_back_clicked() -> void:
	title_card_menu.visible = true
	settings_menu.visible = false
