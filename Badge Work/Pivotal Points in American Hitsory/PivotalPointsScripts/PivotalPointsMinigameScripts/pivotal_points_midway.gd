class_name MidwayController
extends Node2D

var has_drawn = false

@onready var target_1: Area2D = $Clickabletargetasset/Area2D
@onready var target_2: Area2D = $Clickabletargetasset3/Area2D
@onready var target_3: Area2D = $Clickabletargetasset2/Area2D
@onready var targets = [target_1, target_2, target_3]

func _on_timer_timeout() -> void:
	end()

func end():
	if hit_all_targets():
		PivotalPointsGlobals._win()
	else:
		PivotalPointsGlobals._lose()
	get_tree().change_scene_to_packed(PivotalPointsGlobals.INTERMISSION_SCREEN)

func hit_all_targets() -> bool:
	for target in targets:
		if target:
			return false
	return true
