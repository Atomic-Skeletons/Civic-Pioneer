extends Node

@onready var amb_walla: AudioStreamPlayer = $AmbWalla
@onready var amb_foresty: AudioStreamPlayer = $AmbForesty
@onready var music: AudioStreamPlayer = $Music

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	fade_in_sound(amb_foresty)
	fade_in_sound(amb_walla, .7)
	#fade_in_sound(music, .5)


func fade_in_sound(amb: AudioStreamPlayer, target_volume: float = 1):
	amb.play()
	amb.volume_linear = 0
	var tween := create_tween()
	tween.tween_property(amb, "volume_linear", target_volume, 10)
