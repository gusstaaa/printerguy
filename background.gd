extends Node2D

@export var floor_spacing: float = 300.0
@export var floor_count: int = 20
@export var floor_width: float = 1200.0

func _ready() -> void:
	for i in range(floor_count):
		var line := Line2D.new()

		line.add_point(Vector2(-floor_width / 2, -i * floor_spacing))
		line.add_point(Vector2(floor_width / 2, -i * floor_spacing))

		line.width = 3.0
		line.default_color = Color(0.35, 0.4, 0.48, 0.5)

		$Floors.add_child(line)

		var label := Label.new()
		label.text = "ANDAR " + str(i + 1)
		label.position = Vector2(-floor_width / 2 + 20, -i * floor_spacing - 35)
		$Floors.add_child(label)
