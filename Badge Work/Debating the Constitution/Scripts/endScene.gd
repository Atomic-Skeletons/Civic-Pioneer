extends Node
@onready var endText = $Sprites/RichTextLabel
var rulingcount = 0
var amendmentcount = 0



# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	
	if Global.amendment1 == "agree":
		amendmentcount +=1
	if Global.amendment2 == "agree":
		amendmentcount +=1
	if Global.amendment3 == "agree":
		amendmentcount +=1
	if Global.amendment4 == "agree":
		amendmentcount +=1
	if Global.amendment5 == "agree":
		amendmentcount +=1
	
	if Global.choice1 == "agree":
		rulingcount +=1
	if Global.choice2 == "agree":
		rulingcount +=1
	if Global.choice3 == "agree":
		rulingcount +=1
	if Global.choice4 == "agree":
		rulingcount +=1
	# This one's inverted because of the court ruling against him.
	if Global.choice5 == "disagree":
		rulingcount +=1
	
	endText.text = "We hope this was an interesting view into the inner workings of the US Constitution\n\nOverall you agreed with the court on "+str(rulingcount)+"/5 cases.\nAnd you agreed with the relevant amendment on "+str(amendmentcount)+"/5 cases.
	\nRemember. There's no right or wrong answer here. Just a comparison of if you agree or not.\n\n\nPress enter to go back to the main menu"


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if Input.is_action_just_pressed("Enter"):
		SaveDataController.SAVE_FLAGS.badge_debating_the_constitution = true
		TransitionScreen.transition_to_main_menu()
