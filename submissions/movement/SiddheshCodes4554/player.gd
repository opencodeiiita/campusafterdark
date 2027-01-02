extends Sprite2D

@export_range(0.0, 1000.0, 1.0, "or_greater", "suffix:px/s") var speed: float = 200.0

func _process(delta: float) -> void:
	var direction := Input.get_vector("ui_left", "ui_right", "ui_up", "ui_down")
	position += direction * speed * delta
