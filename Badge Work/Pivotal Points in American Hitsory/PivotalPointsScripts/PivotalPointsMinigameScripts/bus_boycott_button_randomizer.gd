extends Button

@onready var marker_left: Marker2D = $"../Marker Left"
@onready var marker_right: Marker2D = $"../Marker Right"
@onready var markers := [marker_left, marker_right]

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	var marker = markers.get(randi_range(0, 1))
	global_position = marker.global_position
