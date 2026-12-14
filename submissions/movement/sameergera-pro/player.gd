extends Node2D

@export var speed: float = 200.0

func _process(delta: float) -> void:
	print("Player script is running")

	var direction = Input.get_vector(
		"ui_left",
		"ui_right",
		"ui_up",
        "ui_down"
	)

	position += direction * speed * delta
