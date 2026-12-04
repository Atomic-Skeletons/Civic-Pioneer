class_name HouseController
extends Node2D

@onready var house_sprites: AnimatedSprite2D = $"House Sprites"
const house_oil_material = preload("uid://bdqbmoowlnh7")
var oiled = false
@onready var happiness_collision: CollisionPolygon2D = $Area2D/CollisionPolygon2D

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	house_sprites.frame = randi_range(0, house_sprites.sprite_frames.get_frame_count("random house")-1)

func oil_up():
	oiled = true
	happiness_collision.disabled = false
	house_sprites.material = house_oil_material


func _on_area_2d_body_entered(body: Node2D) -> void:
	if body is CitizenController:
		var citizen: CitizenController = body
		citizen.temp_happiness -= 2

func _on_area_2d_body_exited(body: Node2D) -> void:
	if body is CitizenController:
		var citizen: CitizenController = body
		citizen.temp_happiness += 2
