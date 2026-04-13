extends CanvasLayer

var _visible_flag: bool = false

func _ready():
	layer = 50
	process_mode = Node.PROCESS_MODE_ALWAYS

	# Fond semi-transparent
	var bg := ColorRect.new()
	bg.color = Color(0.0, 0.0, 0.1, 0.72)
	bg.set_anchors_preset(Control.PRESET_FULL_RECT)
	bg.mouse_filter = Control.MOUSE_FILTER_STOP
	add_child(bg)

	var font := load("res://assets/fonts/Square-Black.ttf") as Font

	# Titre PAUSE
	var title := Label.new()
	title.text = "PAUSE"
	title.add_theme_font_override("font", font)
	title.add_theme_font_size_override("font_size", 64)
	title.add_theme_color_override("font_color", Color.WHITE)
	title.add_theme_color_override("font_outline_color", Color.BLACK)
	title.add_theme_constant_override("outline_size", 4)
	title.set_anchors_preset(Control.PRESET_FULL_RECT)
	title.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	title.vertical_alignment = VERTICAL_ALIGNMENT_CENTER
	title.position.y = -140
	add_child(title)

	# Bouton REPRENDRE
	var btn_resume := _btn("REPRENDRE", font, 38)
	btn_resume.set_anchors_preset(Control.PRESET_CENTER)
	btn_resume.position = Vector2(-150, -20)
	btn_resume.custom_minimum_size = Vector2(300, 62)
	btn_resume.pressed.connect(_resume)
	add_child(btn_resume)

	# Bouton MENU PRINCIPAL
	var btn_menu := _btn("MENU PRINCIPAL", font, 38)
	btn_menu.set_anchors_preset(Control.PRESET_CENTER)
	btn_menu.position = Vector2(-150, 58)
	btn_menu.custom_minimum_size = Vector2(300, 62)
	btn_menu.pressed.connect(_go_menu)
	add_child(btn_menu)

	# Cache par defaut
	hide()

func _btn(text: String, font: Font, font_sz: int) -> Button:
	var b := Button.new()
	b.text = text
	b.add_theme_font_override("font", font)
	b.add_theme_font_size_override("font_size", font_sz)
	return b

func _unhandled_input(event: InputEvent):
	if not event is InputEventKey:
		return
	if event.is_action_pressed("ui_cancel") and not event.is_echo():
		if _visible_flag:
			_resume()
		else:
			_pause()

func _pause():
	_visible_flag = true
	show()
	get_tree().paused = true

func _resume():
	_visible_flag = false
	hide()
	get_tree().paused = false

func _go_menu():
	_visible_flag = false
	hide()
	get_tree().paused = false
	Transition.fade_to("res://scenes/main_menu.tscn")
