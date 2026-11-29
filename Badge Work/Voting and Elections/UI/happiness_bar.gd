class_name BarController
extends Control

var town_variables: TownVariables

@onready var happiness_bar: TextureProgressBar = %"Happiness Bar"
@onready var sadness_bar: TextureProgressBar = %"Sadness Bar"
@onready var happiness_change_indicator: RichTextLabel = %"Happiness Change Indicator"

@onready var people_amount: Label = %"People Amount"

var happiness_bar_tween: Tween
var happiness : int:
	set(value):
		happiness = value
		var happy = max(happiness, 0)
		happiness_bar.value = happy
		var sad = abs(min(happiness, 0))
		sadness_bar.value = sad
var people_amount_tween: Tween
var people_amount_counter: int:
	set(value):
		people_amount_counter = value
		people_amount.text = str(people_amount_counter)

func _ready() -> void:
	town_variables = get_tree().get_first_node_in_group("Town Variables")
	happiness_bar.max_value = town_variables.max_happiness
	sadness_bar.max_value = town_variables.max_happiness
	
	happiness = town_variables.happiness
	
	people_amount_counter = 0
	happiness_change_indicator.self_modulate.a = 0

func _physics_process(_delta: float) -> void:
	var citizen_count = get_tree().get_node_count_in_group("Citizen")
	people_amount_counter = citizen_count
	if Input.is_action_just_pressed("right click"):
		show_happiness_change_indicator(randi_range(-5, 5))

func update_happiness_bar(amount: int):
	happiness_bar.max_value = town_variables.max_happiness
	happiness_bar_tween = Utilities.reset_tween(happiness_bar_tween, self)
	
	happiness_bar_tween.tween_property(self, "happiness", town_variables.happiness, .5)
	
	show_happiness_change_indicator(amount)

func show_happiness_change_indicator(amount: int):
	if amount == 0: return
	var text = ""
	if amount > 0:
		text = "[color=green]+"
	else:
		text = "[color=red]-"
	text += str(abs(amount))
	
	happiness_change_indicator.text = text
	
	var duration = 3
	var dir = Vector2(40, -sign(amount) * 40)
	var position_tween := create_tween()
	position_tween = Utilities.reset_tween(position_tween, self)
	position_tween.tween_property(happiness_change_indicator, "offset_transform_position", dir, duration).from(Vector2.ZERO)
	
	var alpha_tween := create_tween()
	alpha_tween = Utilities.reset_tween(alpha_tween, self)
	alpha_tween.tween_property(happiness_change_indicator, "self_modulate:a", 0, duration).from(1)

func update_people_amount(_amount: int):
	if not town_variables: return
	
	people_amount_tween = Utilities.reset_tween(people_amount_tween, self)
	people_amount_tween.tween_property(self, "people_amount_counter", town_variables.people, .5)
