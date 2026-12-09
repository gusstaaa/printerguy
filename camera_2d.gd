
extends Camera2D

@export var follow_speed: float = 5.0

var highest_y: float = 0.0


func _ready() -> void:
	highest_y = global_position.y


func _process(delta: float) -> void:

	# Registra a maior altura alcançada
	if global_position.y < highest_y:
		highest_y = global_position.y

	# Acompanha a subida, mas nunca desce
	global_position.y = lerp(
		global_position.y,
		highest_y,
		1.0 - exp(-follow_speed * delta)
	)
