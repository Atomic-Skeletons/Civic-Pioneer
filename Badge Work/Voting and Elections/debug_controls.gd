extends Node


@onready var town_variables: TownVariables = %"Town Variables"

@onready var ballot_controller: BallotController = $"../../Ballot Controller"
@onready var bar_controller: BarController = $"../Control"
@onready var building_controller: BuildingController = $"../../../Citiy Map Mask/City Map/Building Positions"
const HOUSE = preload("uid://crqm50076swh5")

#func _input(event: InputEvent) -> void:
	#if event is InputEventKey and event.pressed and not event.echo:
		#if event.keycode == KEY_R:
			#ballot_controller.clear_ballot()
			#ballot_controller.generate_ballot()
		#if event.keycode == KEY_EQUAL:
			#bar_controller.show_happiness_change_indicator(randi_range(-5, 5))
		#if event.keycode == KEY_B:
			#building_controller.spawn_building(HOUSE)
		#if event.keycode == KEY_MINUS:
			#town_variables.add_happiness(-3)
		#if event.keycode == KEY_PLUS:
			#town_variables.add_happiness.bind(1)
		
