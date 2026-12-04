extends Node
class_name MainScript

var game_state = null
var case = 1
var dialogue = null
var visible_override = false

@onready var dialogue_library: DialogueLibrary = $DialogueLibrary
@onready var uncle_sam = $"Sprites/Uncle Sam"
@onready var defendant = $Sprites/Defendant
@onready var decision_page = $"Decision Page"
@onready var amendment = $Amendment
@onready var info_dump = $"Info Dump"

var text = "res://Badge Work/Debating the Constitution/Txt/Intro Dialogue.txt"
const defendant1 = preload("res://Badge Work/Debating the Constitution/Images/People/Final Art/02_Spindly_Woman.png")
const defendant2 = preload("res://Badge Work/Debating the Constitution/Images/People/Final Art/03_Book_man.png")
const defendant3 = preload("res://Badge Work/Debating the Constitution/Images/People/Final Art/04_Hip_Dude.png")
const defendant4 = preload("res://Badge Work/Debating the Constitution/Images/People/Final Art/05_Old_Lady.png")

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	uncle_sam.texture = load("res://Badge Work/Debating the Constitution/Images/People/Final Art/01_Uncle_Sam.png")
	defendant.texture = defendant1
	defendant.hide()
	uncle_sam.hide()
	decision_page.hide()
	amendment.hide()
	info_dump.hide()
	game_state = "intro"
	set_dialogue()
	


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if dialogue_library.finished:
		dialogue_library.finished = false
		case_manager()
	
	if visible_override:
		uncle_sam.show()
		defendant.show()
	else:
		match dialogue_library.character_name:
			"Uncle Sam":
				uncle_sam.show()
			"Cartographer":
				defendant.show()
		
		if dialogue_library.character_name == "Uncle Sam":
			defendant.hide()
		elif dialogue_library.character_name != "Uncle Sam":
			uncle_sam.hide()
			
	
	
		
func case_manager():
	match case:
		1:
			if game_state =="intro":
				text = "res://Badge Work/Debating the Constitution/Txt/Case1 Opening.txt"
			elif game_state =="amendment":
				if Global.choice1 == "agree":
					text = "res://Badge Work/Debating the Constitution/Txt/Case1 Closing Agree.txt"
				else:
					text ="res://Badge Work/Debating the Constitution/Txt/Case1 Closing Disagree.txt"
				
			
			
	if game_state == "intro":
		game_state = "opening"
		set_dialogue()
	elif game_state == "opening":
		game_state = "choice"
		visible_override = true
		decision_page.show()
	elif game_state == "choice":
		game_state = "amendment"
		decision_page.hide()
		amendment.show()
	elif game_state == "amendment":
		game_state = "closing"
		visible_override = false
		amendment.hide()
		set_dialogue()
	elif game_state == "closing":
		game_state = "infodump"
		info_dump.show()
	

func set_dialogue():
	if game_state == "intro":
		dialogue_library.set_dialogue("res://Badge Work/Debating the Constitution/Txt/Intro Dialogue.txt")
	else:
		dialogue_library.set_dialogue(text)
			
			

func _on_red_button_pressed() -> void:
	match case:
		1:
			Global.choice1 = "agree"
			case_manager()

func _on_green_button_pressed() -> void:
	match case:
		1:
			Global.choice1 = "disagree"
			case_manager()


func _on_amendment_button_1_pressed() -> void:
	match case:
		1:
			Global.amendment1 = "disagree"
			case_manager()


func _on_amendment_button_2_pressed() -> void:
	match case:
		1:
			Global.amendment1 = "agree"
			case_manager()


func _on_amendment_button_3_pressed() -> void:
	match case:
		1:
			Global.amendment1 = "disagree"
			case_manager()
