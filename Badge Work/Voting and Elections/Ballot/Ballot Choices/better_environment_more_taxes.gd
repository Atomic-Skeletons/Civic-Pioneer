extends BallotChoice


func _ready() -> void:
	super()
	choice_text = ""
	
	event_queue = [
		town_events.clean_trees,
		town_events.clean_lake,
		town_variables.add_people.bind(-2),
		town_variables.add_happiness.bind(1)
			]

func _can_show_up() -> bool:
	# this option only shows up if the lake is dirty
	var lake_is_dirty = town_checks.dirty_lake
	if lake_is_dirty:
		return true
	else:
		return false
