extends Sprite2D

@export var speed: float = 200.0

func _process(delta: float) -> void:
    var direction: Vector2 = Input.get_vector(
        "ui_left",
        "ui_right",
        "ui_up",
        "ui_down"
    ).normalized()

    position += direction * speed * delta
