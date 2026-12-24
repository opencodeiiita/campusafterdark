extends SceneTree

const MOVEMENT = preload("res://submissions/movement/Pranay207/player.gd")
const ACTIONS = ["ui_left", "ui_right", "ui_up", "ui_down"]
const STEPS = [
	[30, [], 200.0, "Ready"],
	[30, ["ui_right"], 200.0, "Right"],
	[12, ["ui_down"], 200.0, "Down"],
	[30, ["ui_left"], 200.0, "Left"],
	[12, ["ui_up"], 200.0, "Up"],
	[12, ["ui_right", "ui_up"], 200.0, "Diagonal up-right"],
	[12, ["ui_left", "ui_down"], 200.0, "Diagonal down-left"],
	[21, [], 400.0, "Speed changed to 400"],
	[15, ["ui_right"], 400.0, "Right at twice the speed"],
	[15, ["ui_left"], 400.0, "Left at twice the speed"],
	[6, ["ui_up"], 400.0, "Up"],
	[6, ["ui_down"], 400.0, "Down"],
	[9, ["ui_right", "ui_down"], 400.0, "Diagonal down-right"],
	[9, ["ui_left", "ui_up"], 400.0, "Diagonal up-left"],
	[24, [], 400.0, "Finished"],
]

var keeper: Sprite2D
var caption: Label
var step_index: int = 0
var frame_in_step: int = 0


func _initialize() -> void:
	call_deferred("_start")


func _start() -> void:
	var arena = load("res://scenes/roof.tscn").instantiate()
	keeper = arena.get_node("Player")
	keeper.set_script(MOVEMENT)
	root.add_child(arena)
	current_scene = arena
	caption = Label.new()
	caption.position = Vector2(8, 24)
	caption.add_theme_font_size_override("font_size", 14)
	caption.add_theme_color_override("font_outline_color", Color.BLACK)
	caption.add_theme_constant_override("outline_size", 4)
	arena.get_node("HUD").add_child(caption)
	process_frame.connect(_advance_demo)


func _advance_demo() -> void:
	if step_index >= STEPS.size():
		_release_actions()
		print("Movement demo finished; final position: ", keeper.position)
		quit()
		return
	var step = STEPS[step_index]
	if frame_in_step == 0:
		_release_actions()
		keeper.speed = step[2]
		for action in step[1]:
			Input.action_press(action)
		caption.text = "Automated arrow-action demo | Speed: %.0f px/s\n%s" % [keeper.speed, step[3]]
	frame_in_step += 1
	if frame_in_step >= step[0]:
		frame_in_step = 0
		step_index += 1


func _release_actions() -> void:
	for action in ACTIONS:
		Input.action_release(action)
