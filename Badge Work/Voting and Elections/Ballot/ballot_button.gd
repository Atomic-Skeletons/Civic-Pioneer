class_name BallotChoice
extends Button


var town_variables: TownVariables
var town_events: TownEvents
var town_checks: TownChecks

var choice_text: String = "More money invested in hospitals, but less money invested in schools"

var event_queue: Array[Callable] = []

var one_time = false

func _ready() -> void:
	town_variables = get_tree().get_first_node_in_group("Town Variables")
	town_events = get_tree().get_first_node_in_group("Town Events")
	town_checks = get_tree().get_first_node_in_group("Town Checks")
	
	mouse_entered.connect(on_hover)
	mouse_exited.connect(on_unhover)
	button_down.connect(on_unhover)
	button_up.connect(on_hover)
	var label : RichTextLabel = get_child(0)
	if label.text.begins_with("[color=green]"):
		label.text = label.text.replace("[color=green]", "")

func on_hover():
	var label : RichTextLabel = get_child(0)
	if label:
		var current_color: Color = get_theme_color("font_hover_color")
		label.add_theme_color_override("default_color", current_color)

func on_unhover():
	var label : RichTextLabel = get_child(0)
	if label:
		var current_color: Color = get_theme_color("font_color")
		label.add_theme_color_override("default_color", current_color)


func _can_show_up() -> bool:
	return true

func _force_show_up() -> bool:
	return false
