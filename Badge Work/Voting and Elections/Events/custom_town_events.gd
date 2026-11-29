class_name CustomTownEvents
extends Node

@onready var town_controller: TownController = $".."
@onready var town_variables: TownVariables = %"Town Variables"

func choose_custom_event():
	# random chance of any event happening
	if randf() < .5: return
	# get a list of all possible events
	# then randomize it and pick one or something like that
	sick_people()
	

#region Event Functions
@onready var normal_hospital: Sprite2D = %"Normal Hospital"
# sick people leaving the town
func sick_people():
	if (normal_hospital.visible and 
		town_controller.ballot_count > 1):
		town_variables.add_people(-3)
		town_variables.add_happiness(-5)

#endregion
