extends Node2D

@export var player_l : Node2D
@export var player_r : Node2D
@export var kill_plane := 200
@export var text_display_sec := 1.0

@onready var _pl_start = $"P1 Start"
@onready var _pr_start = $"P2 Start"

var _pl_score := 0
var _pr_score := 0

@onready var fight_text = $"Fight Text"
@onready var camera = $"Camera2D"


func _ready() -> void:
	if player_l:
		_pl_start.transform = player_l.transform
		player_l.hitstop_request.connect(_hitstop)
		player_l.player_kod.connect(_on_p1_kod)
		camera.player_l = player_l
	else:
		push_warning("Player 1 not assigned in scene manager")
	
	if player_r:
		_pr_start.transform = player_r.transform
		player_r.hitstop_request.connect(_hitstop)
		player_r.player_kod.connect(_on_p2_kod)
		camera.player_r = player_r
	else:
		push_warning("Player 2 not assigned in scene manager")
	
	fight_text.text = ""
	reset(true)


func _process(_delta: float) -> void:
	# placeholder for testing
	if Input.is_action_just_pressed("ui_focus_next"):
		_pl_score = 0
		_pr_score = 0
		reset()


func _physics_process(_delta: float) -> void:
	if player_l.attack_priority > 0 and \
			player_l.attack_priority >= player_r.attack_priority:
		player_l.activate_weapon_effect()
	else:
		player_l.deactivate_weapon_effect()
	if player_r.attack_priority > 0 and \
			player_r.attack_priority >= player_l.attack_priority:
		player_r.activate_weapon_effect()
	else:
		player_r.deactivate_weapon_effect()
	
	if player_l.position.y > kill_plane or player_r.position.y > kill_plane:
		reset()


func reset(reset_camera=true) -> void:
	player_l.reset(_pl_start.transform)
	player_r.reset(_pr_start.transform)
	if player_l.position.x > player_r.position.x:
		player_l.flip()
		player_r.flip(false)
	else:
		player_r.flip()
		player_l.flip(false)
	if reset_camera:
		camera.center_on_fighters()
		camera.reset_smoothing()
	fight_text.text = ""
	await get_tree().create_timer(0.3).timeout
	fight_text.text = "%s - %s" % [_pl_score, _pr_score]
	await get_tree().create_timer(text_display_sec * 1.5).timeout
	fight_text.text = "Ready?"
	await get_tree().create_timer(text_display_sec).timeout
	fight_text.text = "Fight!"
	await get_tree().create_timer(text_display_sec).timeout
	fight_text.text = ""
	player_l.start()
	player_r.start()


func _hitstop(seconds: float, shake: float):
	camera.screen_shake(shake, seconds)
	Engine.time_scale = 0.02
	await get_tree().create_timer(seconds, true, true, true).timeout
	Engine.time_scale = 1.0


func _on_p1_kod():
	_pr_score += 1


func _on_p2_kod():
	_pl_score += 1
