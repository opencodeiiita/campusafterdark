extends Sprite2D

# Pixels per second. Shows up as "Speed" in the Inspector.
@export var speed: float = 200.0


func _process(delta: float) -> void:
	# get_vector() keeps the length at 1 or less, so diagonals aren't faster.
	var direction := Input.get_vector("ui_left", "ui_right", "ui_up", "ui_down")
	position += direction * speed * delta
