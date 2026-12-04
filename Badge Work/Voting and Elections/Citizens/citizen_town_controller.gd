class_name CitizenController
extends CharacterBody2D

@export var citizen: Citizen
@onready var nav_agent: NavigationAgent2D = $NavigationAgent2D
@export var move_speed: float = 50
@onready var animation_player: AnimationPlayer = $"Wobble Pivot Point/AnimationPlayer"
#@onready var town_var: TownVariables = %"Town Variables"
var pathfinding = false
var leaving = false

var blicky_status = 0:
	set(value):
		blicky_status = value
		citizen.update_gun(value)

# Economic status. -1 to 1.
var income_class = 0:
	set(value):
		income_class = value
		citizen.income_outfit(value)
		citizen.income_hat(value)
		citizen.update_face(clamp(base_happiness + income_class + rand_happiness + temp_happiness, 1, 5))

# Main happiness value. 1 to 5.
var base_happiness = 3:
	set(value):
		base_happiness = value
		#print("New base happiness: " + str(value))
		#print("New happiness: " + str(clamp(base_happiness + income_class + rand_happiness, 1, 5)))
		citizen.update_face(clamp(base_happiness + income_class + rand_happiness + temp_happiness, 1, 5))
		#if (base_happiness + income_class + rand_happiness) < 1 || (clamp(base_happiness + income_class + rand_happiness, 1, 5) == 1 && town_var.happiness < 0):
			#citizen.picket(1)
		#else:
			#citizen.picket(2)

# Creates minor variation in mood across citizens. 1/3 citizens will be 1 mood level up or down.
@onready var rand_happiness = randi_range(-3,3)/3:
	set(value):
		rand_happiness = value
		citizen.update_face(clamp(base_happiness + income_class + rand_happiness + temp_happiness, 1, 5))
		#if (base_happiness + income_class + rand_happiness) < 1 || (clamp(base_happiness + income_class + rand_happiness, 1, 5) == 1 && town_var.happiness < 0):
			#citizen.picket(1)
		#else:
			#citizen.picket(2)
# Called when the node enters the scene tree for the first time.
var temp_happiness = 0:
	set(value):
		temp_happiness = value
		citizen.update_face(clamp(base_happiness + income_class + rand_happiness + temp_happiness, 1, 5))

func _ready() -> void:
	#citizen.randomize_outfit()
	#citizen.randomize_hat()
	income_class = randi_range(-5,5)/5
	citizen.income_outfit(income_class)
	citizen.income_hat(income_class)
	citizen.update_face(clamp(base_happiness + income_class + rand_happiness + temp_happiness, 1, 5))
	
	# Randomize movement speeds
	var random_scale = randf_range(0.9, 1.1)
	move_speed *= random_scale
	animation_player.speed_scale *= random_scale
	
	set_new_random_position()

func _physics_process(_delta: float) -> void:
	if pathfinding:
		var dir = nav_agent.get_next_path_position() - global_position
		dir = dir.normalized()
		velocity = dir * move_speed
		move_and_slide()

func start_moving():
	pathfinding = true
	animation_player.play("wobble")

func set_new_random_position():
	if leaving: return
	await get_tree().process_frame
	nav_agent.target_desired_distance = 5
	start_moving()
	
	var map_rid: RID = nav_agent.get_navigation_map()
	
	# Parameters: (map_rid, navigation_layers_bitmask, uniformly)
	var random_pos: Vector2 = NavigationServer2D.map_get_random_point(map_rid, 1, false)
	
	nav_agent.target_position = random_pos

func _on_navigation_agent_2d_target_reached() -> void:
	if leaving:
		queue_free()
		return
	animation_player.play("idle")
	pathfinding = false
	
	var wait_tween = create_tween()
	wait_tween.tween_interval(randf_range(5,15))
	wait_tween.tween_callback(set_new_random_position)

func leave():
	leaving = true
	remove_from_group("Available Citizen")
	move_speed *= 1.5
	animation_player.speed_scale *= 1.5
	nav_agent.target_desired_distance = 5
	start_moving()
