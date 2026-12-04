extends Node2D

@onready var timer_2: Timer = $Timer2
@onready var sfx_explosion_also_distant: AudioStreamPlayer = $SfxExplosionAlsoDistant

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func _on_timer_timeout() -> void:
	PivotalPointsGlobals._win()
	get_tree().change_scene_to_packed(PivotalPointsGlobals.INTERMISSION_SCREEN)
	pass # Replace with function body.


func _on_button_pressed() -> void:
	PivotalPointsGlobals._lose()
	timer_2.start()
	sfx_explosion_also_distant.play()
	pass # Replace with function body.


func _on_timer_2_timeout() -> void:
	get_tree().change_scene_to_packed(PivotalPointsGlobals.INTERMISSION_SCREEN)
	pass # Replace with function body.
