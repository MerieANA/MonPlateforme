extends CanvasLayer

var score_lbl:  Label
var level_lbl:  Label
var timer_lbl:  Label
var combo_lbl:  Label
var msg_lbl:    Label
var _hearts_node: Node2D

func _ready():
	layer = 20
	var font := load("res://assets/fonts/Square-Black.ttf") as Font

	# --- Barre de fond HUD en haut ---
	var bar := ColorRect.new()
	bar.color = Color(0.0, 0.0, 0.0, 0.45)
	bar.size  = Vector2(1152, 82)
	bar.position = Vector2(0, 0)
	add_child(bar)

	# Ligne de separation subtile
	var line := ColorRect.new()
	line.color = Color(1.0, 1.0, 1.0, 0.08)
	line.size  = Vector2(1152, 1)
	line.position = Vector2(0, 82)
	add_child(line)

	# --- Coin haut gauche : score ---
	score_lbl = _make(font, 22, Color(1.0, 0.92, 0.6), Vector2(16, 8))

	# --- Coeurs sous le score ---
	_hearts_node = Node2D.new()
	_hearts_node.set_script(load("res://scripts/hearts_node.gd"))
	_hearts_node.position = Vector2(28, 48)
	add_child(_hearts_node)

	# --- Haut centre (timer) ---
	timer_lbl = _make(font, 28, Color.WHITE, Vector2(476, 14))

	# --- Haut droite ---
	level_lbl = _make(font, 20, Color(0.75, 0.90, 1.0), Vector2(870, 10))

	# Nom du niveau sous "Niveau X/5"
	var names := {1: "Les Prairies", 2: "Les Rochers", 3: "Les Hauteurs", 4: "La Jungle", 5: "Le Sommet"}
	var name_lbl := _make(font, 14, Color(0.6, 0.75, 0.9), Vector2(870, 36))
	name_lbl.text = names.get(GameState.current_level, "")

	# --- Centre ecran : intro niveau ---
	msg_lbl = _make(font, 42, Color(1.0, 0.92, 0.3), Vector2(0, 260))
	msg_lbl.size               = Vector2(1152, 70)
	msg_lbl.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	msg_lbl.modulate.a         = 0.0
	_show_level_intro()

	# --- Centre ecran : combo ---
	combo_lbl = _make(font, 54, Color(1.0, 0.82, 0.1), Vector2(0, 190))
	combo_lbl.size               = Vector2(1152, 70)
	combo_lbl.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	combo_lbl.modulate.a         = 0.0

func _make(font: Font, font_sz: int, color: Color, pos: Vector2) -> Label:
	var l := Label.new()
	l.position = pos
	l.add_theme_font_override("font", font)
	l.add_theme_font_size_override("font_size", font_sz)
	l.add_theme_color_override("font_color", color)
	l.add_theme_color_override("font_outline_color", Color.BLACK)
	l.add_theme_constant_override("outline_size", 3)
	add_child(l)
	return l

func _show_level_intro():
	var names := {1: "Les Prairies", 2: "Les Rochers", 3: "Les Hauteurs"}
	msg_lbl.text = "NIVEAU %d  —  %s" % [
		GameState.current_level,
		names.get(GameState.current_level, "")
	]
	var tw := create_tween()
	tw.tween_property(msg_lbl, "modulate:a", 1.0, 0.35)
	tw.tween_interval(2.0)
	tw.tween_property(msg_lbl, "modulate:a", 0.0, 0.45)

func _process(delta: float):
	score_lbl.text = "Score : %d" % GameState.score
	level_lbl.text = "Niveau %d / 5" % GameState.current_level

	# Timer
	var t := GameState.level_timer
	timer_lbl.text = "%02d:%05.2f" % [int(t) / 60, fmod(t, 60.0)]
	var threshold: float = GameState.TIME_THRESHOLDS.get(GameState.current_level, 60.0)
	timer_lbl.add_theme_color_override("font_color",
		Color(1.0, 0.3, 0.3) if t > threshold else Color.WHITE)

	# Combo
	if GameState.combo > 1:
		combo_lbl.text     = "x%d  COMBO !" % GameState.combo
		combo_lbl.modulate.a = min(combo_lbl.modulate.a + delta * 8.0, 1.0)
	else:
		combo_lbl.modulate.a = max(combo_lbl.modulate.a - delta * 3.0, 0.0)

	# Redessine les coeurs a chaque frame
	_hearts_node.queue_redraw()
