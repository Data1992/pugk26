extends Control

var level_1 = load("res://first_steps/level_1.tscn")
var level_2 = load("res://interaction/level_2.tscn")
var level_3 = load("res://ui/main_ui.tscn")
var level_4 = load("res://resources/level_4.tscn")
var level_5 = load("res://physics/level_5.tscn")
var level_6 = load("res://ai_nav/level_ai_nav.tscn")

@onready var exit_panel: VBoxContainer = %ExitPanel

func _ready() -> void:
	var is_mobile = OS.has_feature("mobile") 
	var is_web = OS.has_feature("web")
	if is_web or is_mobile:
		var parent = exit_panel.get_parent()
		parent.remove_child(exit_panel)

func _on_button_level_1_pressed() -> void:
	_set_level(level_1)

func _on_button_level_2_pressed() -> void:
	_set_level(level_2)

func _on_button_level_3_pressed() -> void:
	_set_level(level_3)

func _on_button_level_4_pressed() -> void:
	_set_level(level_4)

func _on_button_level_5_pressed() -> void:
	_set_level(level_5)

func _on_button_level_6_pressed() -> void:
	_set_level(level_6)

func _on_button_exit_pressed() -> void:
	get_tree().root.propagate_notification(NOTIFICATION_WM_CLOSE_REQUEST)

func _set_level(level: PackedScene):
	get_tree().change_scene_to_packed(level)

func _notification(what: int) -> void:
	if what == NOTIFICATION_WM_CLOSE_REQUEST:
		get_tree().quit()
