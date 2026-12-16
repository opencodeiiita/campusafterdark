extends Sprite2D

## Movement speed in pixels per second. Change it in the Inspector.
@export var speed: float = 200.0


func _process(delta: float) -> void:
	# get_vector() limits the length to 1, so diagonal movement is not faster.
	var direction := Input.get_vector("ui_left", "ui_right", "ui_up", "ui_down")
	position += direction * speed * delta
