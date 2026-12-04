extends Node2D

var hovered = false
var grabbed = false
@onready var end_area: Area2D = $"../End Target/Area2D"
@onready var line_2d: FreeDrawLine2D = $"../Line2D"

@onready var pivotal_points_doi: MidwayController = $".."

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	if Input.is_action_just_pressed("left click") and hovered:
		grabbed = true
	if Input.is_action_just_released("left click"):
		grabbed = false
	
	if grabbed:
		line_2d.draw()
		global_position = lerp(global_position, get_global_mouse_position(), .3)

var scale_tween : Tween
func _on_area_2d_mouse_entered() -> void:
	hovered = true
	scale_tween = Utilities.reset_tween(scale_tween, self)
	scale_tween.tween_property(self, "scale", Vector2(1.2, 1.2), .3)

func _on_area_2d_mouse_exited() -> void:
	hovered = false
	scale_tween = Utilities.reset_tween(scale_tween, self)
	scale_tween.tween_property(self, "scale", Vector2.ONE, .3)


func _on_area_2d_area_entered(area: Area2D) -> void:
	if area == end_area:
		pivotal_points_doi.end()
	area.get_parent().queue_free()
