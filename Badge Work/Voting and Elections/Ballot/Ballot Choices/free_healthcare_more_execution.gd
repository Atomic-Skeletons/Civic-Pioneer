extends BallotChoice


func _ready() -> void:
	super()
	choice_text = ""
	
	event_queue = [
		town_events.free_hospital, 
		func():
			town_variables.add_people(5)
			,
		func():
			town_variables.add_happiness(-1)
			]
