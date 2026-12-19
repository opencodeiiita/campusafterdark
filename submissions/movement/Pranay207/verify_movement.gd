extends SceneTree

const MOVEMENT = preload("res://submissions/movement/Pranay207/player.gd")
const ACTIONS = ["ui_left", "ui_right", "ui_up", "ui_down"]
const EPSILON: float = 0.001

var failures: int = 0
var assertions: int = 0


func _initialize() -> void:
	call_deferred("_verify")


func _check(condition: bool, description: String) -> void:
	assertions += 1
	if not condition:
		failures += 1
		push_error(description)


func _release_actions() -> void:
	for action in ACTIONS:
		Input.action_release(action)


func _sample(mover: Sprite2D, actions: Array, deltas: Array, move_speed: float) -> Vector2:
	_release_actions()
	mover.position = Vector2.ZERO
	mover.speed = move_speed
	for action in actions:
		Input.action_press(action)
	for delta in deltas:
		mover._process(delta)
	_release_actions()
	return mover.position


func _verify() -> void:
	var mover = MOVEMENT.new()
	root.add_child(mover)
	mover.set_process(false)
	var directions = {
		"ui_right": Vector2.RIGHT,
		"ui_left": Vector2.LEFT,
		"ui_up": Vector2.UP,
		"ui_down": Vector2.DOWN,
	}
	for action in directions:
		var actual = _sample(mover, [action], [0.25], 200.0)
		_check(actual.is_equal_approx(directions[action] * 50.0), action + " moves 50 pixels in 0.25s")
	var arrow_keys = {"ui_left": KEY_LEFT, "ui_right": KEY_RIGHT, "ui_up": KEY_UP, "ui_down": KEY_DOWN}
	for action in arrow_keys:
		var arrow_is_bound: bool = false
		for event in InputMap.action_get_events(action):
			if event is InputEventKey and (event.keycode == arrow_keys[action] or event.physical_keycode == arrow_keys[action]):
				arrow_is_bound = true
		_check(arrow_is_bound, action + " is bound to its arrow key")

	var diagonal = _sample(mover, ["ui_right", "ui_down"], [0.25], 200.0)
	_check(absf(diagonal.length() - 50.0) < EPSILON, "diagonal distance matches a straight move")
	_check(absf(diagonal.x - diagonal.y) < EPSILON, "diagonal axes contribute equally")
	_check(_sample(mover, ["ui_left", "ui_right"], [0.25], 200.0).is_zero_approx(), "opposite keys cancel")
	_check(_sample(mover, [], [1.0], 200.0).is_zero_approx(), "no input leaves position unchanged")
	_check(_sample(mover, ["ui_right"], [0.0], 200.0).is_zero_approx(), "zero delta does not move")

	var one_frame = _sample(mover, ["ui_right"], [1.0], 200.0)
	var four_frames = _sample(mover, ["ui_right"], [0.25, 0.25, 0.25, 0.25], 200.0)
	_check(one_frame.is_equal_approx(four_frames), "movement is independent of frame subdivision")
	_check(_sample(mover, ["ui_right"], [0.25], 400.0).is_equal_approx(Vector2(100.0, 0.0)), "doubling Speed doubles distance")

	var speed_is_editable: bool = false
	for property in mover.get_property_list():
		if property.name == "speed":
			speed_is_editable = property.type == TYPE_FLOAT and (property.usage & PROPERTY_USAGE_EDITOR) != 0
	_check(speed_is_editable, "Speed is exported as an editable float in the Inspector")
	_release_actions()
	mover.free()
	print("Movement verification: %d assertions, %d failures" % [assertions, failures])
	quit(1 if failures else 0)
