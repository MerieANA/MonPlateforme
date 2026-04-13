extends Control

func _ready():
	var font = load("res://assets/fonts/Square-Black.ttf")

	# Fond
	var bg = ColorRect.new()
	bg.color = Color(0.08, 0.10, 0.18)
	bg.set_anchors_preset(Control.PRESET_FULL_RECT)
	add_child(bg)

	# Titre
	var title = _lbl("MON PLATEFORME", font, 58, Color(1, 0.85, 0.2))
	title.set_anchors_preset(Control.PRESET_FULL_RECT)
	title.vertical_alignment = VERTICAL_ALIGNMENT_CENTER
	title.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	title.position.y = -160
	add_child(title)

	# Sous-titre
	var sub = _lbl("3 niveaux  |  Pommes a collecter  |  Escargots a eviter", font, 22, Color(0.8, 0.8, 0.8))
	sub.set_anchors_preset(Control.PRESET_FULL_RECT)
	sub.vertical_alignment = VERTICAL_ALIGNMENT_CENTER
	sub.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	sub.position.y = -80
	add_child(sub)

	# Bouton JOUER
	var btn_play = _btn("  JOUER  ", font, 38)
	btn_play.set_anchors_preset(Control.PRESET_CENTER)
	btn_play.position = Vector2(-140, -10)
	btn_play.custom_minimum_size = Vector2(280, 62)
	btn_play.pressed.connect(func():
		GameState.reset()
		Transition.fade_to("res://scenes/level.tscn")
	)
	add_child(btn_play)

	# Bouton NIVEAUX
	var btn_levels = _btn("  NIVEAUX  ", font, 38)
	btn_levels.set_anchors_preset(Control.PRESET_CENTER)
	btn_levels.position = Vector2(-140, 68)
	btn_levels.custom_minimum_size = Vector2(280, 62)
	btn_levels.pressed.connect(func():
		Transition.fade_to("res://scenes/level_select.tscn")
	)
	add_child(btn_levels)

	# Bouton OPTIONS
	var btn_opts = _btn("  OPTIONS  ", font, 38)
	btn_opts.set_anchors_preset(Control.PRESET_CENTER)
	btn_opts.position = Vector2(-140, 146)
	btn_opts.custom_minimum_size = Vector2(280, 62)
	btn_opts.pressed.connect(func():
		Transition.fade_to("res://scenes/options_menu.tscn")
	)
	add_child(btn_opts)

	# Controles
	var ctrl = _lbl("Fleches : Marcher   Espace : Sauter   X : Dash", font, 18, Color(0.5, 0.5, 0.5))
	ctrl.set_anchors_preset(Control.PRESET_FULL_RECT)
	ctrl.vertical_alignment = VERTICAL_ALIGNMENT_BOTTOM
	ctrl.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	ctrl.position.y = -28
	add_child(ctrl)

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
