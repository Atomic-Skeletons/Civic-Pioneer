class_name Clickable
extends Area2D

var mouse_inside = false
const TRASH = preload("uid://d2g3f5yo38kj2")


@export_category("Trash")
@export var has_trash = false
@export var trash_num = 2

@export_category("Findable")
@export var Findable = false
@export var Name:String

@export_category("Level")
@export var current_level = "Everglades"
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.

func trashy_time():
		if trash_num > 0:
			var trash = TRASH.instantiate()
			add_sibling(trash)
			trash.global_position = global_position
			trash.scale.x = .2
			trash.scale.y = .2
			trash_num-=1
		else:has_trash = false
func check_completion():
	var LBox = %LBox
	var RBox = %RBox
	var Box_list = LBox.get_children() + RBox.get_children()
	for child in Box_list:
		if !child.found: return false
	return true

func findy_time():
	var LBox = %LBox
	var RBox = %RBox
	var Box_list = LBox.get_children() + RBox.get_children()
	for child in Box_list:
		child.check_name(Name)
#can be rewritten in any nodes using this class
func clicked():
	if has_trash:trashy_time()
	if Findable:findy_time()
	print("I just got clicked")
	
func check_mouse_inside() -> bool:
	var target_position := get_global_mouse_position()
	# 1. Get the direct 2D world physics space state
	var space_state := get_world_2d().direct_space_state
	
	# 2. Configure the point query parameters
	var query := PhysicsPointQueryParameters2D.new()
	query.position = target_position
	
	# Optional configurations:
	# query.collision_mask = 1       # Query specific collision layers
	query.collide_with_areas = true # Include Area2D nodes (default is false)
	# query.collide_with_bodies = true # Include Physics bodies (default is true)
	
	# 3. Fetch all intersections (returns an array of Dictionaries, up to 32 by default)
	var results := space_state.intersect_point(query)
	
	# 4. Extract the object references from the dictionaries
	for result in results:
		if result.collider == self: return true
	
	return false


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	mouse_inside = check_mouse_inside()
	if check_completion():
		#print("complete")
		match current_level:
			"Everglades":
				get_tree().change_scene_to_file("res://Badge Work/American Outdoors/FINALTESTSCENES-ANIMATED_PHOTOGRAPHS/YELLOWSTONE_PHOTO-ANIMATED.tscn")
			"YellowStone":
				#SaveFlags.badge_american_outdoors = true
				get_tree().change_scene_to_file("res://Menu Scenes/Main Menu/Main Menu.tscn")
	if Input.is_action_just_pressed("left click") and mouse_inside:
		clicked()
