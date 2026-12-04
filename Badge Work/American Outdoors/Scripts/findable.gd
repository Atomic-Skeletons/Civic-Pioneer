extends TextureRect

@onready var icon: TextureRect = $Icon
@export var filled_in: TextureRect

@export var found = false
@export var Name:String
var just_clicked = true
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.

func check_name(check):
	if check == Name: found = true
# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if !found:filled_in.hide()
	else: 
		filled_in.show()
		if just_clicked:
			found = true
			%CameraNoise.play()
			just_clicked = false
