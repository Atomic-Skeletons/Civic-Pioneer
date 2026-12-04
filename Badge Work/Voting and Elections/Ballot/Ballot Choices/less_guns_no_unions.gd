extends BallotChoice


func _ready() -> void:
	super()
	choice_text = ""
	
	event_queue = [
		town_events.less_guns,
		town_variables.add_people.bind(-5),
		town_variables.add_happiness.bind(3)
			]

func _can_show_up() -> bool:
	if town_checks.has_guns:
		return true
	return false
