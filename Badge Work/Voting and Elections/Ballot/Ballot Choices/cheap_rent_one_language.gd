extends BallotChoice


func _ready() -> void:
	super()
	choice_text = ""
	
	event_queue = [
		#town_events.cheap_rent,
		town_variables.add_people.bind(-5)
			]
