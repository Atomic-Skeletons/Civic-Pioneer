extends Node2D

var has_drawn = false
@onready var sfx_writing: AudioStreamPlayer = $SfxWriting

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if Input.is_action_just_pressed("left click"):
		has_drawn = true
		sfx_writing.play()
	if Input.is_action_just_released("left click"):
		sfx_writing.stop()
	pass

func _on_timer_timeout() -> void:
	if has_drawn:
		PivotalPointsGlobals._win()
	else:
		PivotalPointsGlobals._lose()
	get_tree().change_scene_to_packed(PivotalPointsGlobals.INTERMISSION_SCREEN)
	pass # Replace with function body.
