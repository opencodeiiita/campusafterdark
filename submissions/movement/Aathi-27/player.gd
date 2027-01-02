extends Sprite2D

## How fast the Keeper moves, in pixels per second.
## Change it in the Inspector without touching the code.
@export var speed: float = 200.0

func _process(delta: float) -> void:
	# Input.get_vector uses the built-in ui_left/ui_right/ui_up/ui_down actions
	# and returns a vector whose length is at most 1, so moving diagonally is
	# not faster than moving straight.
	var direction := Input.get_vector("ui_left", "ui_right", "ui_up", "ui_down")
	position += direction * speed * delta
