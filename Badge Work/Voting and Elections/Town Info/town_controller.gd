class_name TownController
extends Node

@onready var town_variables: TownVariables = %"Town Variables"
@onready var town_events: TownEvents = %"Town Events"
@onready var custom_town_events: CustomTownEvents = %"Custom Town Events"
@onready var town_checks: TownChecks = %"Town Checks"

var event_queue: Array[Callable] = []

var event_delay_seconds := 2

@onready var ballot_controller: BallotController = $"CanvasLayer/Ballot Controller"

var ballot_count = 0

func _ready() -> void:
	#await get_tree().create_timer(1).timeout
	start_next_ballot()

func event_queue_done():
	# clear the ballot after the ballot is done playing out
	custom_town_events.choose_custom_event()
	event_queue.clear()
	ballot_controller.clear_ballot()
	start_next_ballot()

func start_next_ballot():
	ballot_controller.generate_ballot()

func start_time_pass():
	var event_tween: Tween = create_tween()
	event_tween = Utilities.reset_tween(event_tween, self)
	
	for event in event_queue:
		event_tween.tween_interval(event_delay_seconds)
		event_tween.tween_callback(event)
	
	# after the last event happens
	event_tween.tween_interval(event_delay_seconds)
	event_tween.tween_callback(event_queue_done)
	ballot_count += 1
