extends Node

@onready var amb_walla: AudioStreamPlayer = $AmbWalla
@onready var amb_foresty: AudioStreamPlayer = $AmbForesty

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	fade_in_amb(amb_foresty)


func fade_in_amb(amb: AudioStreamPlayer):
	amb.play()
	amb.volume_linear = 0
	var tween := create_tween()
	tween.tween_property(amb, "volume_linear", 1, 10)
