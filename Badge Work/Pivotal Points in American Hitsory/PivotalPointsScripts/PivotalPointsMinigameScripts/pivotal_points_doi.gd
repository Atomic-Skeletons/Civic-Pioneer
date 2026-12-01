extends Node2D

var point1 : Vector2 = Vector2(0, 0)
var width : int = 10
var draw_color : Color = Color.DARK_RED

var _point2 : Vector2

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	var mouse_position = get_viewport().get_mouse_position()
	if mouse_position != _point2:
		_point2 = mouse_position
	
	pass

func _freeDraw() -> void:
	draw_line(point1, _point2, draw_color, width)
	pass

func _on_timer_timeout() -> void:
	PivotalPointsGlobals._lose()
	get_tree().change_scene_to_packed(PivotalPointsGlobals.INTERMISSION_SCREEN)
	pass # Replace with function body.
