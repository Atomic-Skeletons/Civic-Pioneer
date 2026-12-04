extends Control

@onready var voting_collected : VBoxContainer = $"MarginContainer/GridContainer/Voting and Elections/VBoxContainer"
@onready var debating_collected: VBoxContainer = $"MarginContainer/GridContainer/Debating the Constitution/VBoxContainer"
@onready var pivotal_collected: VBoxContainer = $"MarginContainer/GridContainer/Pivotal Points in American History/VBoxContainer"
@onready var outdoors_collected: VBoxContainer = $"MarginContainer/GridContainer/American Outdoors/VBoxContainer"

func _ready() -> void:
	# save game when entering the main menu
	SaveDataController.save_game()
	if SaveDataController.SAVE_FLAGS.badge_voting_and_elections:
		voting_collected.show()
	if SaveDataController.SAVE_FLAGS.badge_debating_the_constitution:
		debating_collected.show()
	if SaveDataController.SAVE_FLAGS.badge_pivotal_points_in_american_history:
		pivotal_collected.show()
	if SaveDataController.SAVE_FLAGS.badge_american_outdoors:
		outdoors_collected.show()
