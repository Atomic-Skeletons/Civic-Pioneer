extends BallotChoice


func _ready() -> void:
	super()
	choice_text = ""
	
	event_queue = [
		town_events.free_hospital, 
		town_variables.add_people.bind(3),
		town_events.more_ads
			]
