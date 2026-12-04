extends BallotChoice


func _ready() -> void:
	super()
	choice_text = ""
	
	event_queue = [
		town_events.worse_hospital, 
		town_events.fancy_school,
		town_variables.add_happiness.bind(3),
		town_variables.add_people.bind(-3)
		]
