extends CenterContainer

@onready var title_card_menu := $TitleCardAndMenu
@onready var settings_menu := $SettingsMenu
@onready var side_select_menu := $SideSelect


func _ready() -> void:
	title_card_menu.visible = true
	settings_menu.visible = false
	side_select_menu.visible = false


func show_main_title() -> void:
	title_card_menu.visible = true


func show_side_select() -> void:
	side_select_menu.visible = true


func show_settings() -> void:
	settings_menu.visible = true
