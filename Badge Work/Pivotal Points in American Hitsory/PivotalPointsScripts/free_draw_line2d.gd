class_name FreeDrawLine2D
extends Line2D

@export var self_draw = true

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	if self_draw and Input.is_action_pressed("left click"):
		draw()
	
	if Input.is_action_just_released("left click"):
		var new_line: FreeDrawLine2D = duplicate()
		add_sibling(new_line)
		new_line.clear_points()
		process_mode = Node.PROCESS_MODE_DISABLED

func draw():
	add_point(get_global_mouse_position())
