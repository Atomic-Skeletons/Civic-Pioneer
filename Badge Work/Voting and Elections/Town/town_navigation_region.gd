extends NavigationRegion2D


func _ready() -> void:
	await get_tree().process_frame
	bake_navigation_polygon(false)
