extends BallotChoice


func _ready() -> void:
	super()
	choice_text = ""
	
	event_queue = [
		town_events.start_war, 
		town_variables.add_people.bind(-3, true),
		#town_events.minus_taxes, 
		town_variables.add_happiness.bind(1)
			]
