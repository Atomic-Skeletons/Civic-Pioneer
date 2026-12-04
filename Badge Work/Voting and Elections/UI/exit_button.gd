extends Button

func _on_pressed() -> void:
	SaveDataController.SAVE_FLAGS.badge_voting_and_elections = true
	TransitionScreen.transition_to_main_menu()
