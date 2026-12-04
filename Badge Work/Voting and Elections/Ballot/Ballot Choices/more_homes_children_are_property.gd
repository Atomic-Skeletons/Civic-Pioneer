extends BallotChoice


func _ready() -> void:
	super()
	choice_text = ""
	
	event_queue = [
		town_events.more_homes, 
		town_variables.add_people.bind(5),
		town_variables.add_happiness.bind(-3)
			]
