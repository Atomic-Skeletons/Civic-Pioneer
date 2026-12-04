extends BallotChoice


func _ready() -> void:
	super()
	choice_text = ""
	
	event_queue = [
		town_events.start_war, 
		town_events.free_hospital,
		func():
			town_variables.add_people(-4, true)
			,
		func():
			town_variables.add_happiness(+2)
			]
