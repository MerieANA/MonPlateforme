extends CanvasLayer

var _rect: ColorRect
var _is_busy: bool = false

func _ready():
	layer = 100
	process_mode = Node.PROCESS_MODE_ALWAYS

	_rect = ColorRect.new()
	_rect.color = Color(0, 0, 0, 0)
	_rect.set_anchors_preset(Control.PRESET_FULL_RECT)
	_rect.mouse_filter = Control.MOUSE_FILTER_IGNORE
	add_child(_rect)

func fade_to(path: String, duration: float = 0.4):
	if _is_busy:
		return
	_is_busy = true

	# Fade in (noir)
	var tw := create_tween()
	tw.tween_property(_rect, "color:a", 1.0, duration)
	await tw.finished

	get_tree().change_scene_to_file(path)
	await get_tree().process_frame
	await get_tree().process_frame

	# Fade out (transparent)
	var tw2 := create_tween()
	tw2.tween_property(_rect, "color:a", 0.0, duration)
	await tw2.finished

	_is_busy = false
