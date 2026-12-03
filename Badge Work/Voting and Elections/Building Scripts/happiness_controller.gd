extends Area2D

@export var happiness_impact: int = 0

func _ready() -> void:
	self.body_entered.connect(_on_body_entered)
	self.body_exited.connect(_on_body_exited)

func _on_body_entered(body: Node2D):
	if body is CitizenController:
		var citizen: CitizenController = body
		citizen.rand_happiness += happiness_impact

func _on_body_exited(body: Node2D):
	if body is CitizenController:
		var citizen: CitizenController = body
		citizen.rand_happiness -= happiness_impact
