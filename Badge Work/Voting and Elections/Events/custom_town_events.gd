class_name CustomTownEvents
extends Node

@onready var town_controller: TownController = $".."
@onready var town_variables: TownVariables = %"Town Variables"

func choose_custom_event(event_queue: Array[Callable]):
	# random chance of an event happening
	if randf() < .5:
		return event_queue
	# get a list of all possible events
	# then randomize it and pick one or something like that
	var callable = sick_people()
	
	if callable.is_null(): return event_queue
	
	# append the selected event
	event_queue.append(callable)
	return event_queue

#region Event Functions
@onready var normal_hospital: Sprite2D = %"Normal Hospital"
# sick people leaving the town
func sick_people() -> Callable:
	if (normal_hospital.visible and 
		town_controller.ballot_count > 1):
		return town_variables.add_people.bind(3)
	return Callable()

#endregion
