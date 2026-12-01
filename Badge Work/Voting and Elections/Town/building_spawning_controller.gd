class_name BuildingController
extends Node2D

@onready var town: Node2D = %Town

func _ready() -> void:
	var buildings = get_tree().get_nodes_in_group("Building")
	for building: Node2D in buildings:
		var spawn_point := take_free_spawn_point()
		building.global_position = spawn_point.global_position


func _process(_delta: float) -> void:
	pass


func spawn_building(building_scene: PackedScene):
	var spawn_point : Node2D = take_free_spawn_point()
	if not spawn_point: return
	
	var building : Node2D = building_scene.instantiate()
	
	town.add_child(building)
	
	building.global_position = spawn_point.global_position
	
	var duration = .2
	var tween := Utilities.reset_tween(create_tween(), self)
	tween.tween_property(building, "global_scale", building.global_scale, duration).from(Vector2.ZERO)


func take_free_spawn_point() -> Node2D:
	var possible_spawn_points : Array[Node2D] = []
	for child: Node2D in get_children():
		if child.visible:
			possible_spawn_points.append(child)
	
	if possible_spawn_points.size() == 0:
		return null
	
	var spawn_point : Node2D = possible_spawn_points.get(randi_range(0, possible_spawn_points.size()-1))
	spawn_point.hide()
	return spawn_point
