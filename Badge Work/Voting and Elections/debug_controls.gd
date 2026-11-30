extends Node



@onready var ballot_controller: BallotController = $"../../Ballot Controller"
@onready var bar_controller: BarController = $"../Control"

func _input(event: InputEvent) -> void:
	if event is InputEventKey and event.pressed and not event.echo:
		if event.keycode == KEY_R:
			ballot_controller.clear_ballot()
			ballot_controller.generate_ballot()
		if event.keycode == KEY_EQUAL:
			bar_controller.show_happiness_change_indicator(randi_range(-5, 5))
