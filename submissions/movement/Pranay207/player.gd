extends Sprite2D

@export var speed: float = 200.0


func _process(delta: float) -> void:
	# get_vector limits the length to one, so diagonals keep the same speed.
	var direction: Vector2 = Input.get_vector("ui_left", "ui_right", "ui_up", "ui_down")
	position += direction * speed * delta
