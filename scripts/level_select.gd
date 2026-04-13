extends Control

const TOTAL_LEVELS := 5
const LEVEL_NAMES  := {1: "Les Prairies", 2: "Les Rochers", 3: "Les Hauteurs", 4: "La Jungle", 5: "Le Sommet"}
const LEVEL_COLS   := Color(0.1, 0.3, 0.5)   # placeholder, per-level below

func _ready():
	var font := load("res://assets/fonts/Square-Black.ttf") as Font

	# Fond
	var bg := ColorRect.new()
	bg.color = Color(0.06, 0.08, 0.14)
	bg.set_anchors_preset(Control.PRESET_FULL_RECT)
	add_child(bg)

	# Titre
	var title := _lbl("CHOISIR UN NIVEAU", font, 44, Color(1.0, 0.85, 0.2))
	title.set_anchors_preset(Control.PRESET_FULL_RECT)
	title.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	title.vertical_alignment   = VERTICAL_ALIGNMENT_TOP
	title.position.y = 18
	add_child(title)

	# Couleur de fond de chaque carte
	var level_bgs := {
		1: Color(0.10, 0.30, 0.50),
		2: Color(0.35, 0.22, 0.10),
		3: Color(0.20, 0.20, 0.25),
		4: Color(0.12, 0.28, 0.12),
		5: Color(0.08, 0.18, 0.35),
	}

	# --- Rangee 1 : niveaux 1-2-3 ---
	var card_w: int = 240
	var card_h: int = 240
	var gap:    int = 24
	var row1_total: int = 3 * card_w + 2 * gap   # 768
	var row1_x: int = (1152 - row1_total) / 2    # 192
	var row1_y: int = 70

	for i in 3:
		var lv: int = i + 1
		_create_card(lv, row1_x + i * (card_w + gap), row1_y, card_w, card_h, level_bgs[lv], font)

	# --- Rangee 2 : niveaux 4-5 ---
	var row2_total: int = 2 * card_w + 1 * gap   # 504
	var row2_x: int = (1152 - row2_total) / 2    # 324
	var row2_y: int = row1_y + card_h + gap       # 334

	for i in 2:
		var lv: int = i + 4
		_create_card(lv, row2_x + i * (card_w + gap), row2_y, card_w, card_h, level_bgs[lv], font)

	# Bouton RETOUR
	var btn_back := _btn("RETOUR", font, 30)
	btn_back.set_anchors_preset(Control.PRESET_CENTER)
	btn_back.position = Vector2(-80, 250)
	btn_back.custom_minimum_size = Vector2(160, 50)
	btn_back.pressed.connect(func(): Transition.fade_to("res://scenes/main_menu.tscn"))
	add_child(btn_back)


func _create_card(lv: int, cx: int, cy: int, cw: int, ch: int, bg_col: Color, font: Font):
	var unlocked: bool = lv == 1 or GameState.stars.get(lv - 1, 0) > 0

	# Fond carte
	var card := ColorRect.new()
	card.position = Vector2(cx, cy)
	card.size     = Vector2(cw, ch)
	card.color    = bg_col if unlocked else Color(0.10, 0.10, 0.13)
	add_child(card)

	# Bordure (simulée par un ColorRect plus grand derrière)
	var border := ColorRect.new()
	border.position = Vector2(cx - 2, cy - 2)
	border.size     = Vector2(cw + 4, ch + 4)
	border.color    = Color(1, 1, 1, 0.12) if unlocked else Color(0.3, 0.3, 0.3, 0.2)
	border.z_index  = -1
	add_child(border)

	# Numero
	var col_text: Color = Color(1, 1, 1) if unlocked else Color(0.35, 0.35, 0.35)
	var lbl_num := _lbl("NIVEAU %d" % lv, font, 26, col_text)
	lbl_num.position = Vector2(cx, cy + 10)
	lbl_num.custom_minimum_size = Vector2(cw, 32)
	lbl_num.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	add_child(lbl_num)

	# Nom
	var lbl_name := _lbl(LEVEL_NAMES.get(lv, ""), font, 16, Color(0.80, 0.92, 1.0) if unlocked else Color(0.30, 0.30, 0.30))
	lbl_name.position = Vector2(cx, cy + 46)
	lbl_name.custom_minimum_size = Vector2(cw, 22)
	lbl_name.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	add_child(lbl_name)

	# Etoiles
	var s: int = GameState.stars.get(lv, 0)
	var star_str := ""
	for i in 3:
		star_str += ("★" if i < s else "☆")
	var lbl_stars := _lbl(star_str, font, 36, Color(1.0, 0.85, 0.1) if unlocked else Color(0.25, 0.25, 0.25))
	lbl_stars.position = Vector2(cx, cy + 74)
	lbl_stars.custom_minimum_size = Vector2(cw, 46)
	lbl_stars.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	add_child(lbl_stars)

	# Meilleur temps
	var bt: float = GameState.best_times.get(lv, -1.0)
	var time_str := "Meilleur : --:--" if bt < 0.0 else "Meilleur : %s" % _fmt(bt)
	var lbl_time := _lbl(time_str, font, 15, Color(0.65, 0.90, 0.65) if unlocked else Color(0.25, 0.25, 0.25))
	lbl_time.position = Vector2(cx, cy + 130)
	lbl_time.custom_minimum_size = Vector2(cw, 22)
	lbl_time.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	add_child(lbl_time)

	if not unlocked:
		var lbl_lock := _lbl("VERROUILLE", font, 16, Color(0.55, 0.30, 0.15))
		lbl_lock.position = Vector2(cx, cy + 165)
		lbl_lock.custom_minimum_size = Vector2(cw, 26)
		lbl_lock.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
		add_child(lbl_lock)
	else:
		var btn := _btn("JOUER", font, 22)
		btn.position = Vector2(cx + 40, cy + 175)
		btn.custom_minimum_size = Vector2(cw - 80, 46)
		var lv_cap: int = lv
		btn.pressed.connect(func():
			GameState.current_level = lv_cap
			GameState.reset_for_level()
			Transition.fade_to("res://scenes/level.tscn")
		)
		add_child(btn)


func _lbl(text: String, font: Font, font_sz: int, color: Color) -> Label:
	var l := Label.new()
	l.text = text
	l.add_theme_font_override("font", font)
	l.add_theme_font_size_override("font_size", font_sz)
	l.add_theme_color_override("font_color", color)
	l.add_theme_color_override("font_outline_color", Color.BLACK)
	l.add_theme_constant_override("outline_size", 2)
	return l

func _btn(text: String, font: Font, font_sz: int) -> Button:
	var b := Button.new()
	b.text = text
	b.add_theme_font_override("font", font)
	b.add_theme_font_size_override("font_size", font_sz)
	return b

func _fmt(t: float) -> String:
	var m: int   = int(t) / 60
	var s: float = fmod(t, 60.0)
	return "%02d:%05.2f" % [m, s]
