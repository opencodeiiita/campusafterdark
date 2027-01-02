extends Sprite2D

## How fast the Keeper moves, in pixels per second.
## Editable from the Inspector, so the speed can be tuned without touching code.
@export var speed: float = 200.0

func _process(delta: float) -> void:
	# Arrow keys only. get_vector returns a direction of length 1 (or 0 when idle),
	# so diagonal movement is not faster than straight movement.
	var direction := Input.get_vector("ui_left", "ui_right", "ui_up", "ui_down")
	position += direction * speed * delta
