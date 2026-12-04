extends Node
class_name MainScript

var game_state = null
var case = 1
var dialogue = null
var opening = "res://Badge Work/Debating the Constitution/Txt/Intro Dialogue.txt"
@onready var dialogue_library: DialogueLibrary = $DialogueLibrary
@onready var uncle_sam = $"Sprites/Uncle Sam"
@onready var defendant = $Sprites/Defendant

const defendant1 = preload("res://Badge Work/Debating the Constitution/Images/People/Final Art/02_Spindly_woman.png")

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	uncle_sam.texture = load("res://Badge Work/Debating the Constitution/Images/People/Final Art/01_Uncle_sam.png")
	defendant.texture = defendant1
	defendant.hide()
	uncle_sam.hide()
	game_state = "intro"
	set_dialogue()
	


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if dialogue_library.finished:
		dialogue_library.finished = false
		case_manager()
	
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
			if game_state == "intro":
				game_state = "opening"
				opening = "res://Badge Work/Debating the Constitution/Txt/Case1 Opening.txt"
				set_dialogue()

func set_dialogue():
	match game_state:
		"intro":
			dialogue_library.set_dialogue("res://Badge Work/Debating the Constitution/Txt/Intro Dialogue.txt")
		"opening":
			dialogue_library.set_dialogue(opening)
			
