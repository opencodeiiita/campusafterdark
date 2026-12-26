extends Sprite2D

@export var speed: float = 200.0


func _process(delta: float) -> void:
	var direction := Input.get_vector("ui_left", "ui_right", "ui_up", "ui_down")
	if direction.length() > 1.0:
		direction = direction.normalized()
	position += direction * speed * delta
