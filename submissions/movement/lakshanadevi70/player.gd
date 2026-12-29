extends Sprite2D

@export var speed: float = 200.0

func _process(delta: float) -> void:
	var direction := Vector2.ZERO

	direction.x = Input.get_axis("ui_left", "ui_right")
	direction.y = Input.get_axis("ui_up", "ui_down")

	direction = direction.normalized()

	position += direction * speed * delta