class_name BallotController
extends Control

signal selected_ballot(ballot: BallotChoice)


@onready var all_ballot_buttons: FlowContainer = %"All Ballot Buttons"
@onready var ballot_holder: VBoxContainer = %"Ballot Holder"
var current_ballot_choices : Array[BallotChoice] = []
@onready var pass_ballot_button: Button = %"Pass Ballot Button"

@onready var town_controller: TownController = owner

var unpicked_ballot_buttons: Array[PackedScene]

func _ready() -> void:
	clear_ballot_nodes()
	hide()

func _process(_delta: float) -> void:
	update_ballot_visuals()

func generate_ballot():
	# randomly pick 3 ballots and spawn them for the player
	# to choose from 
	var possible_ballots: Array[BallotChoice] = []
	for ballot: BallotChoice in all_ballot_buttons.get_children():
		if ballot._can_show_up():
			possible_ballots.append(ballot)
	
	for child in ballot_holder.get_children():
		possible_ballots.shuffle()
		
		var ballot_button : BallotChoice = possible_ballots.pop_front()
		
		if not ballot_button: break
		
		ballot_button.reparent(child)
		
		if not ballot_button.pressed.is_connected(on_ballot_choice_pressed):
			ballot_button.pressed.connect(on_ballot_choice_pressed.bind(ballot_button))
		
		current_ballot_choices.append(ballot_button)
		ballot_button.on_hover()
		ballot_button.on_unhover()
	# make the menu and the button visible
	show()

var selected_ballot_choice: BallotChoice

func on_ballot_choice_pressed(ballot_choice: BallotChoice):
	selected_ballot_choice = ballot_choice

func update_ballot_visuals():
	if not selected_ballot_choice:
		pass_ballot_button.disabled = true
		return
	else:
		pass_ballot_button.disabled = false
	
	for ballot: BallotChoice in current_ballot_choices:
		ballot.offset_transform_enabled = true
		if ballot == selected_ballot_choice:
			ballot.offset_transform_scale = lerp(ballot.offset_transform_scale, Vector2(1.2,1.2), .2)
		else:
			ballot.offset_transform_scale = lerp(ballot.offset_transform_scale, Vector2.ONE, .2)

func on_ballot_passed():
	town_controller.event_queue = selected_ballot_choice.event_queue
	town_controller.start_time_pass()
	
	#current_ballot_choices.remove_at(current_ballot_choices.find(ballot_choice))
	
	selected_ballot.emit(selected_ballot_choice)
	hide()
	return_unselected_ballots()

func return_unselected_ballots():
	var unselected : Array[BallotChoice] = get_unselected_ballots()
	for ballot in unselected:
		ballot.reparent(all_ballot_buttons)
		current_ballot_choices.remove_at(current_ballot_choices.find(ballot))


func get_unselected_ballots() -> Array[BallotChoice]:
	#if selected_ballot_choice:
		#return current_ballot_choices
	var unselected_ballot_choices : Array[BallotChoice] = []
	for ballot in current_ballot_choices:
		if ballot != selected_ballot_choice:
			unselected_ballot_choices.append(ballot)
	return unselected_ballot_choices

func clear_ballot():
	return_unselected_ballots()
	for ballot_button : BallotChoice in current_ballot_choices:
		ballot_button.queue_free()
	selected_ballot_choice = null
	
	current_ballot_choices.clear()

func clear_ballot_nodes():
	return_unselected_ballots()
	for child in ballot_holder.get_children():
		if child.get_children().size() > 0:
			var child_child = child.get_child(0)
			child_child.queue_free()
