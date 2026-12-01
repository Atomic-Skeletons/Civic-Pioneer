class_name LakeController
extends Node2D

@export var starting_points : Array[Node2D]
@onready var lake: Node2D = $Node2D
@onready var dirty_lake: Sprite2D = %"Dirty Lake"
@onready var town_checks: TownChecks = %"Town Checks"

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	lake.global_position = starting_points.get(randi_range(0, starting_points.size()-1)).global_position
	lake.global_rotation_degrees = randf_range(0, 360)
	dirty_lake.self_modulate.a = 0

func fade_in_dirty_lake():
	town_checks.dirty_lake = true
	var duration = 2
	var alpha_tween := Utilities.reset_tween(create_tween(), self)
	alpha_tween.tween_property(dirty_lake, "self_modulate:a", 1, duration).from(0)

func fade_out_dirty_lake():
	town_checks.dirty_lake = false
	var duration = 2
	var alpha_tween := Utilities.reset_tween(create_tween(), self)
	alpha_tween.tween_property(dirty_lake, "self_modulate:a", 0, duration).from(1)


func _on_happiness_controller_body_entered(body: Node2D) -> void:
	if body is CitizenController:
		var citizen: CitizenController = body
		if not town_checks.dirty_lake:
			citizen.rand_happiness += 1
		else:
			citizen.rand_happiness -= 1


func _on_happiness_controller_body_exited(body: Node2D) -> void:
	if body is CitizenController:
		var citizen: CitizenController = body
		if not town_checks.dirty_lake:
			citizen.rand_happiness -= 1
		else:
			citizen.rand_happiness += 1
