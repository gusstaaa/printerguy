class_name PaperParticle
extends Node2D

@export var gravity: float = 180.0

var velocity: Vector2 = Vector2.ZERO
var rotation_speed: float = 0.0
var lifetime: float = 2.0


func _ready() -> void:
	rotation_speed = randf_range(-5.0, 5.0)


func _physics_process(delta: float) -> void:
	# Movimento do papel
	velocity.y += gravity * delta
	position += velocity * delta

	# Rotação
	rotation += rotation_speed * delta

	# Tempo de vida
	lifetime -= delta

	if lifetime <= 0.0:
		queue_free()
