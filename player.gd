
extends CharacterBody2D

@export var gravity: float = 500.0
@export var thrust: float = 900.0

# Movimento horizontal
@export var horizontal_speed: float = 500.0
@export var acceleration: float = 700.0
@export var friction: float = 400.0

# Inclinação do personagem
@export var max_tilt_degrees: float = 25.0
@export var tilt_speed: float = 100.0

@onready var sprite: Sprite2D = $Sprite2D

# Emissão de papel
@export var paper_scene: PackedScene
@export var paper_interval: float = 0.08

@onready var left_printer: Marker2D = $LeftPrinter
@onready var right_printer: Marker2D = $RightPrinter

var paper_timer: float = 0.0


func _physics_process(delta: float) -> void:

	# Gravidade
	velocity.y += gravity * delta

	# Impulso das impressoras
	if Input.is_action_pressed("fly"):
		velocity.y -= thrust * delta
		
	# Emissão de papel
	if Input.is_action_pressed("fly"):
		paper_timer += delta

		if paper_timer >= paper_interval:
			paper_timer = 0.0
			spawn_paper(left_printer)
			spawn_paper(right_printer)
	else:
		paper_timer = 0.0

	# Movimento horizontal
	var direction := Input.get_axis("left", "right")

	if direction != 0:
		velocity.x = move_toward(
			velocity.x,
			direction * horizontal_speed,
			acceleration * delta
		)
	else:
		velocity.x = move_toward(
			velocity.x,
			0.0,
			friction * delta
		)

# Inclinação baseada na direção pressionada
	var target_rotation: float = deg_to_rad(
		max_tilt_degrees * direction
	)

	sprite.rotation = move_toward(
		sprite.rotation,
		target_rotation,
		deg_to_rad(tilt_speed) * delta
	)

	move_and_slide()

func spawn_paper(printer: Marker2D) -> void:
	
	if paper_scene == null:
		return

	var paper: PaperParticle = paper_scene.instantiate()

	get_tree().current_scene.add_child(paper)

	paper.global_position = printer.global_position

	paper.velocity = Vector2(
		randf_range(-100.0, 100.0),
		randf_range(100.0, 250.0)
	)
