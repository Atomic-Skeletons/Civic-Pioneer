extends Node2D

@onready var judge_talk = $Label
@onready var button_1 = $VBoxContainer/Button1
@onready var button_2 = $VBoxContainer/Button2
@onready var button_3 = $VBoxContainer/Button3

var answer_key = {
	"No, I'm not a commie." : 0,
	"Yes, I'm a commie." : 0,
	"A friend of mine is a commie." : 0,
	"What's wrong with being a commie." : 0
	
}

var answers = answer_key.keys()


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	answers.shuffle()
	
	button_1.text = answers[0]
	button_2.text = answers[1]
	button_3.text = answers[2]


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func _on_timer_timeout() -> void:
	PivotalPointsGlobals._lose()
	judge_talk.text = "Guilty."
	get_tree().change_scene_to_packed(PivotalPointsGlobals.INTERMISSION_SCREEN)


func _on_button_1_pressed() -> void:
	if button_1.text == "No, I'm not a commie." or button_1.text == "A friend of mine is a commie.":
		PivotalPointsGlobals._win()
		judge_talk.text = "You are free to go."
		get_tree().change_scene_to_packed(PivotalPointsGlobals.INTERMISSION_SCREEN)
		
	else:
		PivotalPointsGlobals._lose()
		judge_talk.text = "Guilty."
		get_tree().change_scene_to_packed(PivotalPointsGlobals.INTERMISSION_SCREEN)
	


func _on_button_2_pressed() -> void:
		if button_2.text == "No, I'm not a commie." or button_2.text == "A friend of mine is a commie.":
			PivotalPointsGlobals._win()
			judge_talk.text = "You are free to go."
			get_tree().change_scene_to_packed(PivotalPointsGlobals.INTERMISSION_SCREEN)

		else:
			PivotalPointsGlobals._lose()
			judge_talk.text = "Guilty."
			get_tree().change_scene_to_packed(PivotalPointsGlobals.INTERMISSION_SCREEN)


func _on_button_3_pressed() -> void:
	if button_3.text == "No, I'm not a commie." or button_3.text == "A friend of mine is a commie.":
		PivotalPointsGlobals._win()
		judge_talk.text = "You are free to go."
		get_tree().change_scene_to_packed(PivotalPointsGlobals.INTERMISSION_SCREEN)
		
	else:
		PivotalPointsGlobals._lose()
		judge_talk.text = "Guilty."
		get_tree().change_scene_to_packed(PivotalPointsGlobals.INTERMISSION_SCREEN)
