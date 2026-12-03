extends Camera2D

var max_zoom = 5
var prev_mouse_pos := Vector2.ZERO

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if Input.is_action_just_pressed("zoom_in"):
		zoom += Vector2(.1, .1)
	elif Input.is_action_just_pressed("zoom_out"):
		zoom -= Vector2(.1, .1)
	zoom = clamp(zoom, Vector2.ONE, Vector2(max_zoom, max_zoom))
	
	var mouse_move = prev_mouse_pos - get_global_mouse_position()
	if Input.is_action_pressed("camera_drag"):
		global_position += mouse_move
	else:
		prev_mouse_pos = get_global_mouse_position()
		global_position = get_screen_center_position()
