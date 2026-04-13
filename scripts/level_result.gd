extends Control

func _ready():
	var font := load("res://assets/fonts/Square-Black.ttf") as Font
	var lv := GameState.current_level
	var names := {1: "Les Prairies", 2: "Les Rochers", 3: "Les Hauteurs", 4: "La Jungle", 5: "Le Sommet"}

	# Fond semi-transparent sur le niveau (on revient pas en arriere)
	var bg := ColorRect.new()
	bg.color = Color(0.05, 0.08, 0.15, 0.93)
	bg.set_anchors_preset(Control.PRESET_FULL_RECT)
	add_child(bg)

	# Titre
	_lbl("NIVEAU %d TERMINE !" % lv, font, 52, Color(1.0, 0.85, 0.2), Vector2(0, -210))

	# Nom du niveau
	_lbl(str(names.get(lv, "")), font, 30, Color(0.7, 0.85, 1.0), Vector2(0, -148))

	# Etoiles
	var s: int = GameState.stars.get(lv, 1)
	var star_text := ""
	for i in 3:
		star_text += ("★" if i < s else "☆")
	_lbl(star_text, font, 64, Color(1.0, 0.85, 0.2), Vector2(0, -60))

	# Temps
	var t := GameState.level_timer
	var bt: float = GameState.best_times.get(lv, -1.0)
	var time_str := "Temps : %s" % _fmt(t)
	if bt > 0.0:
		time_str += "   (meilleur : %s)" % _fmt(bt)
	_lbl(time_str, font, 26, Color.WHITE, Vector2(0, 30))

	# Pommes
	var apple_str := "Pommes : %d / %d" % [GameState.level_apples, GameState.total_apples]
	_lbl(apple_str, font, 26, Color(1.0, 0.5, 0.5), Vector2(0, 72))

	# Score total
	_lbl("Score total : %d" % GameState.score, font, 28, Color(0.6, 1.0, 0.6), Vector2(0, 118))

	# Bouton
	var btn := Button.new()
	btn.text = "CONTINUER"
	btn.add_theme_font_override("font", font)
	btn.add_theme_font_size_override("font_size", 36)
	btn.set_anchors_preset(Control.PRESET_CENTER)
	btn.position = Vector2(-145, 170)
	btn.custom_minimum_size = Vector2(290, 65)
	btn.pressed.connect(func(): GameState.next_level())
	add_child(btn)

func _lbl(text: String, font: Font, font_sz: int, color: Color, offset: Vector2) -> Label:
	var l := Label.new()
	l.text = text
	l.add_theme_font_override("font", font)
	l.add_theme_font_size_override("font_size", font_sz)
	l.add_theme_color_override("font_color", color)
	l.add_theme_color_override("font_outline_color", Color.BLACK)
	l.add_theme_constant_override("outline_size", 3)
	l.set_anchors_preset(Control.PRESET_FULL_RECT)
	l.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	l.vertical_alignment = VERTICAL_ALIGNMENT_CENTER
	l.position.y += offset.y
	add_child(l)
	return l

func _fmt(t: float) -> String:
	var m: int = int(t) / 60
	var s: float = fmod(t, 60.0)
	return "%02d:%05.2f" % [m, s]
