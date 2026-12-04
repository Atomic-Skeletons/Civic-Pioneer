extends BallotChoice


func _ready() -> void:
	super()
	choice_text = ""
	
	event_queue = [
		town_events.colorful_trees, 
		town_events.expensive_food,
		func():
			town_variables.add_people(-3)
			]
