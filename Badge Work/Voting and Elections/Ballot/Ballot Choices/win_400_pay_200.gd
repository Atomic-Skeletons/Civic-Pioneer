extends BallotChoice


func _ready() -> void:
	super()
	choice_text = ""
	
	event_queue = [
		#town_events.clean_trees, 
		town_variables.add_people.bind(6),
		town_variables.add_happiness.bind(-2)
			]
