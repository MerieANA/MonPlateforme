extends Control

func _ready():
	var font = load("res://assets/fonts/Square-Black.ttf")

	var bg = ColorRect.new()
	bg.color = Color(0.06, 0.12, 0.06)
	bg.set_anchors_preset(Control.PRESET_FULL_RECT)
	add_child(bg)

	var title = _lbl("VICTOIRE !", font, 72, Color(0.3, 1.0, 0.4))
	title.set_anchors_preset(Control.PRESET_FULL_RECT)
	title.vertical_alignment = VERTICAL_ALIGNMENT_CENTER
	title.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	title.position.y = -160
	add_child(title)

	var score = _lbl("Score total : %d pts" % GameState.score, font, 32, Color.WHITE)
	score.set_anchors_preset(Control.PRESET_FULL_RECT)
	score.vertical_alignment = VERTICAL_ALIGNMENT_CENTER
	score.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	score.position.y = -55
	add_child(score)

	var congrats = _lbl("Bravo, tu as complete les 5 niveaux !", font, 26, Color(0.9, 0.9, 0.6))
	congrats.set_anchors_preset(Control.PRESET_FULL_RECT)
	congrats.vertical_alignment = VERTICAL_ALIGNMENT_CENTER
	congrats.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	congrats.position.y = 5
	add_child(congrats)

	var btn_retry = _btn("REJOUER", font, 36)
	btn_retry.set_anchors_preset(Control.PRESET_CENTER)
	btn_retry.position = Vector2(-260, 75)
	btn_retry.custom_minimum_size = Vector2(230, 60)
	btn_retry.pressed.connect(func():
		GameState.reset()
		Transition.fade_to("res://scenes/level.tscn")
	)
	add_child(btn_retry)

	var btn_menu = _btn("MENU", font, 36)
	btn_menu.set_anchors_preset(Control.PRESET_CENTER)
	btn_menu.position = Vector2(30, 75)
	btn_menu.custom_minimum_size = Vector2(230, 60)
	btn_menu.pressed.connect(func():
		Transition.fade_to("res://scenes/main_menu.tscn")
	)
	add_child(btn_menu)

func _lbl(text: String, font: Font, font_sz: int, color: Color) -> Label:
	var l = Label.new()
	l.text = text
	l.add_theme_font_override("font", font)
	l.add_theme_font_size_override("font_size", font_sz)
	l.add_theme_color_override("font_color", color)
	l.add_theme_color_override("font_outline_color", Color.BLACK)
	l.add_theme_constant_override("outline_size", 3)
	return l

func _btn(text: String, font: Font, font_sz: int) -> Button:
	var b = Button.new()
	b.text = text
	b.add_theme_font_override("font", font)
	b.add_theme_font_size_override("font_size", font_sz)
	return b
