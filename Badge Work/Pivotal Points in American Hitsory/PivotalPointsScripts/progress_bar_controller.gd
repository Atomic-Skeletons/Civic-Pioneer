class_name ProgressBarController
extends TextureProgressBar

@export var timer: Timer


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	var progress = timer.time_left/timer.wait_time
	value = progress*100
	var gradient : GradientTexture2D = texture_progress
	var new_color : Color
	if progress > .5:
		var new_prog = (progress - .5) * 2
		new_color = lerp(Color.GREEN, Color.ORANGE, 1-new_prog)
	else:
		var new_prog = (progress) * 2
		new_color = lerp(Color.ORANGE, Color.RED, 1-new_prog)
	gradient.gradient.set_color(0, new_color)
