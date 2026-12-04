extends Node
class_name MainScript

var game_state = null
var case = 1
var dialogue = null
var visible_override = false
var musPlaying = false

@onready var dialogue_library: DialogueLibrary = $DialogueLibrary
@onready var uncle_sam = $"Sprites/Uncle Sam"
@onready var defendant = $Sprites/Defendant
@onready var decision_page = $"Decision Page"
@onready var amendment = $Amendment
@onready var info_dump = $"Info Dump"
@onready var decision_text = $"Decision Page/Decision Text"
@onready var amendmentchoice1 = $Amendment/Button1
@onready var amendmentchoice2 = $Amendment/Button2
@onready var amendmentchoice3 = $Amendment/Button3
@onready var infopage = $"Info Dump/InfoPage"

@onready var sfxBus = $"SFX Audio Node"
@onready var musBus = $"MUS Audio Node"

const gavel = preload("res://Badge Work/Debating the Constitution/Audio/SFX_Gavel_Echo_3_Wacks.wav")
const paper = preload("res://Badge Work/Debating the Constitution/Audio/SFX_Paper_Shuffling.wav")
const walla = preload("res://Badge Work/Debating the Constitution/Audio/AMB_Courthouse_Walla.wav")

var text = "res://Badge Work/Debating the Constitution/Txt/Intro Dialogue.txt"
const uncleSamNormal = preload("res://Badge Work/Debating the Constitution/Images/People/Final Art/01_Uncle_Sam.png")
const uncleSamElated = preload("res://Badge Work/Debating the Constitution/Images/People/Final Art/01 Uncle Sam Elated.png")
const uncleSamSad = preload("res://Badge Work/Debating the Constitution/Images/People/Final Art/01 Uncle Sam Sad.png")
const defendant1 = preload("res://Badge Work/Debating the Constitution/Images/People/Final Art/02_Spindly_Woman.png")
const defendant1Elated = preload("res://Badge Work/Debating the Constitution/Images/People/Final Art/02 Spindly Woman Elated.png")
const defendant1Sad = preload("res://Badge Work/Debating the Constitution/Images/People/Final Art/02 Spindly Woman Sad.png")
const defendant2 = preload("res://Badge Work/Debating the Constitution/Images/People/Final Art/03_Book_man.png")
const defendant2Elated = preload("res://Badge Work/Debating the Constitution/Images/People/Final Art/03 Book Man Elated.png")
const defendant2Sad = preload("res://Badge Work/Debating the Constitution/Images/People/Final Art/03 Book Man Sad.png")
const defendant3 = preload("res://Badge Work/Debating the Constitution/Images/People/Final Art/04_Hip_Dude.png")
const defendant3Elated = preload("res://Badge Work/Debating the Constitution/Images/People/Final Art/04 Hip Dude Elated.png")
const defendant3Sad = preload("res://Badge Work/Debating the Constitution/Images/People/Final Art/04 Hip Dude Sad.png")
const defendant4 = preload("res://Badge Work/Debating the Constitution/Images/People/Final Art/05_Old_Lady.png")
const defendant4Elated = preload("res://Badge Work/Debating the Constitution/Images/People/Final Art/05 Old Lady Elated.png")
const defendant4Sad = preload("res://Badge Work/Debating the Constitution/Images/People/Final Art/05 Old Lady Sad.png")
const defendant5 = preload("res://Badge Work/Debating the Constitution/Images/People/Final Art/07_Nuncle_sam.png")

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	uncle_sam.texture = uncleSamNormal
	defendant.texture = defendant1
	defendant.hide()
	uncle_sam.hide()
	decision_page.hide()
	amendment.hide()
	info_dump.hide()
	game_state = "intro"
	set_dialogue()
	
	sfxBus.stream = walla
	sfxBus.play()
	
	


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
			"Gadget":
				defendant.show()
			"Gunner":
				defendant.show()
			"Baba":
				defendant.show()
			"Nuncle Sam":
				defendant.show()
		
		if dialogue_library.character_name == "Uncle Sam":
			defendant.hide()
		elif dialogue_library.character_name != "Uncle Sam":
			uncle_sam.hide()
	if Input.is_action_just_pressed("Enter"):
		if game_state == "infodump":
			case_manager()
	
	
		
func case_manager():
	# Does the bulk of changing text and sprite textures for each case.
	match case:
		1:
			if game_state =="intro":
				text = "res://Badge Work/Debating the Constitution/Txt/Case1 Opening.txt"
			elif game_state =="amendment":
				if Global.choice1 == "agree":
					text = "res://Badge Work/Debating the Constitution/Txt/Case1 Closing Agree.txt"
					defendant.texture = defendant1Elated
					uncle_sam.texture = uncleSamSad
				else:
					text ="res://Badge Work/Debating the Constitution/Txt/Case1 Closing Disagree.txt"
					uncle_sam.texture = uncleSamElated
					defendant.texture = defendant1Sad
			elif game_state =="infodump":
				defendant.texture = defendant2
				text = "res://Badge Work/Debating the Constitution/Txt/Case2 Opening.txt"
		2:
			if game_state =="opening":
				decision_text.text = "Were the students in their right to carry books?"
				amendmentchoice3.text = "8th Amendment:\n\nRight against cruel or unusual punishments"
				infopage.text = "This is based off of the 1969 case Tinker v. Des Moines\n\nIn this case students were protesting the US Government's involvement in Vietname by wearing black armbands.\n\nThe Supreme Court ruled that their suspension was unlawful under 1st Amendment Rights."
			elif game_state =="amendment":
				if Global.choice2 == "agree":
					uncle_sam.texture = uncleSamSad
					defendant.texture = defendant2Elated
					text = "res://Badge Work/Debating the Constitution/Txt/Case2 Closing Agree.txt"
				else:
					uncle_sam.texture = uncleSamElated
					defendant.texture = defendant2Sad
					text = "res://Badge Work/Debating the Constitution/Txt/Case2 Closing Disagree.txt"
			elif game_state =="infodump":
				defendant.texture = defendant3
				text = "res://Badge Work/Debating the Constitution/Txt/Case3 Opening.txt"
		3:
			if game_state =="opening":
				decision_text.text = "Was he in his right to own a gun?"
				amendmentchoice2.text = "2nd Amendment:\n\nRight to bear arms."
				infopage.text = "This is based off of the 2008 case D.C. v. Heller\n\nIn this case Heller was not permitted to own a firearm because of the unique laws in D.C.\n\nThe Supreme Court ruled that he was allowed to own a firearm under the 2nd Amendment."
			elif game_state =="amendment":
				if Global.choice3 == "agree":
					uncle_sam.texture = uncleSamSad
					defendant.texture = defendant3Elated
					text = "res://Badge Work/Debating the Constitution/Txt/Case3 Closing Agree.txt"
				else:
					uncle_sam.texture = uncleSamElated
					defendant.texture = defendant3Sad
					text = "res://Badge Work/Debating the Constitution/Txt/Case3 Closing Disagree.txt"
			elif game_state =="infodump":
				defendant.texture = defendant4
				text = "res://Badge Work/Debating the Constitution/Txt/Case4 Opening.txt"
		4:
			if game_state =="opening":
				decision_text.text = "Should she have been appointed a lawyer?"
				amendmentchoice2.text = "6th Amendment:\n\nRight to a fair trial."
				infopage.text = "This is based off of the 1963 case Gideon v. Wainright\n\nIn this case Clarence Gideon was denied a lawyer due to the serious nature of his crime.\n\nThe Supreme Court ruled that was unlawful under the 6th Amendment."
			elif game_state =="amendment":
				if Global.choice4 == "agree":
					uncle_sam.texture = uncleSamSad
					defendant.texture = defendant4Elated
					text = "res://Badge Work/Debating the Constitution/Txt/Case4 Closing Agree.txt"
				else:
					uncle_sam.texture = uncleSamElated
					defendant.texture = defendant4Sad
					text = "res://Badge Work/Debating the Constitution/Txt/Case4 Closing Disagree.txt"
			elif game_state =="infodump":
				defendant.texture = defendant5
				text = "res://Badge Work/Debating the Constitution/Txt/Case5 Opening.txt"
		5:
			if game_state =="opening":
				decision_text.text = "Should he be allowed to use Uncle Sam's image?"
				amendmentchoice2.text = "5th Amendment:\n\nRight against self incrimination"
				amendmentchoice3.text = "6th Amendment:\n\nRight to a fair trial."
				infopage.text = "This is based off of the 2024 case Vidal v. Elster\n\nIn this case Steve Elster was trying to sell shirts with \"TRUMP TOO SMALL\" on them.\n\nIn this case the Supreme Court ruled that 1st amendment rights do not protect this use."
			elif game_state =="amendment":
				if Global.choice5 == "agree":
					uncle_sam.texture = uncleSamSad
					text = "res://Badge Work/Debating the Constitution/Txt/Case5 Closing Agree.txt"
				else:
					uncle_sam.texture = uncleSamElated
					text = "res://Badge Work/Debating the Constitution/Txt/Case5 Closing Disagree.txt"
			elif game_state =="infodump":
				sfxBus.stream = paper
				sfxBus.play()
				get_tree().change_scene_to_file("res://Badge Work/Debating the Constitution/Scenes/End Scene.tscn")

	#Don't touch this stuff. This should work regardless of the case.
	if game_state =="infodump":
		case += 1
			
	if game_state == "intro":
		uncle_sam.texture = uncleSamNormal
		if !musPlaying:
			musPlaying = true
			musBus.play()
		game_state = "opening"
		set_dialogue()
	elif game_state == "opening":
		sfxBus.stream = paper
		sfxBus.play()
		game_state = "choice"
		visible_override = true
		decision_page.show()
	elif game_state == "choice":
		sfxBus.play()
		game_state = "amendment"
		decision_page.hide()
		amendment.show()
	elif game_state == "amendment":
		game_state = "closing"
		visible_override = false
		amendment.hide()
		sfxBus.stream = gavel
		sfxBus.play()
		set_dialogue()
	elif game_state == "closing":
		sfxBus.stream = paper
		sfxBus.play()
		game_state = "infodump"
		info_dump.show()
	else:
		info_dump.hide()
		game_state = "intro"
	

func set_dialogue():
	if game_state == "intro":
		dialogue_library.set_dialogue("res://Badge Work/Debating the Constitution/Txt/Intro Dialogue.txt")
	else:
		dialogue_library.set_dialogue(text)
			
			

# I hardcoded everything in here, because I'm a lazy bastard.
func _on_red_button_pressed() -> void:
	match case:
		1:
			Global.choice1 = "agree"
			case_manager()
		2:
			Global.choice2 = "disagree"
			case_manager()
		3:
			Global.choice3 = "disagree"
			case_manager()
		4:
			Global.choice4 = "disagree"
			case_manager()
		5:
			Global.choice5 = "disagree"
			case_manager()

func _on_green_button_pressed() -> void:
	match case:
		1:
			Global.choice1 = "disagree"
			case_manager()
		2:
			Global.choice2 = "agree"
			case_manager()
		3:
			Global.choice3 = "agree"
			case_manager()
		4:
			Global.choice4 = "agree"
			case_manager()
		5:
			Global.choice5 = "agree"
			case_manager()


func _on_amendment_button_1_pressed() -> void:
	match case:
		1:
			Global.amendment1 = "disagree"
			case_manager()
		2:
			Global.amendment2 = "agree"
			case_manager()
		3:
			Global.amendment3 = "disagree"
			case_manager()
		4:
			Global.amendment4 = "disagree"
			case_manager()
		5:
			Global.amendment5 = "agree"
			case_manager()


func _on_amendment_button_2_pressed() -> void:
	match case:
		1:
			Global.amendment1 = "agree"
			case_manager()
		2:
			Global.amendment2 = "disagree"
			case_manager()
		3:
			Global.amendment3 = "agree"
			case_manager()
		4:
			Global.amendment4 = "agree"
			case_manager()
		5:
			Global.amendment5 = "disagree"
			case_manager()


func _on_amendment_button_3_pressed() -> void:
	match case:
		1:
			Global.amendment1 = "disagree"
			case_manager()
		2:
			Global.amendment2 = "disagree"
			case_manager()
		3:
			Global.amendment3 = "disagree"
			case_manager()
		4:
			Global.amendment4 = "disagree"
			case_manager()
		5:
			Global.amendment5 = "disagree"
			case_manager()
