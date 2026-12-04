extends Node2D

@onready var tree_sprite: AnimatedSprite2D = $"Tree Sprite"


func _ready() -> void:
	tree_sprite.frame = randi_range(0, tree_sprite.sprite_frames.get_frame_count("default")-1)
