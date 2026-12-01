extends BallotChoice


func _ready() -> void:
	super()
	choice_text = ""
	
	event_queue = [
		town_events.add_park, 
		town_variables.add_people.bind(2),
		#town_events.more_taxes, 
		town_variables.add_happiness.bind(-1)
			]
