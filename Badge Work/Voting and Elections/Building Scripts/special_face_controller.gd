extends Area2D

@export var face: int = 0

func _ready() -> void:
	self.body_entered.connect(_on_body_entered)
	self.body_exited.connect(_on_body_exited)

func _on_body_entered(body: Node2D):
	if body is CitizenController && body != get_parent():
		var citizen: CitizenController = body
		citizen.citizen.special_face(face)

func _on_body_exited(body: Node2D):
	if body is CitizenController && body != get_parent():
		var citizen: CitizenController = body
		citizen.citizen.special = false
		citizen.rand_happiness = citizen.rand_happiness
