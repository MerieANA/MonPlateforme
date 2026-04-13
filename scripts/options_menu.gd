extends Control

func _ready():
	var font := load("res://assets/fonts/Square-Black.ttf") as Font

	# Fond
	var bg := ColorRect.new()
	bg.color = Color(0.06, 0.08, 0.14)
	bg.set_anchors_preset(Control.PRESET_FULL_RECT)
	add_child(bg)

	# Titre
	var title := _lbl("OPTIONS", font, 52, Color(1.0, 0.85, 0.2))
	title.set_anchors_preset(Control.PRESET_FULL_RECT)
	title.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	title.vertical_alignment = VERTICAL_ALIGNMENT_TOP
	title.position.y = 60
	add_child(title)

	# --- Volume Musique ---
	var lbl_music := _lbl("Volume Musique", font, 28, Color.WHITE)
	lbl_music.position = Vector2(326, 200)
	lbl_music.custom_minimum_size = Vector2(300, 36)
	add_child(lbl_music)

	var slider_music := HSlider.new()
	slider_music.min_value = 0.0
	slider_music.max_value = 100.0
	slider_music.step = 1.0
	slider_music.value = GameState.music_volume * 100.0
	slider_music.position = Vector2(326, 244)
	slider_music.custom_minimum_size = Vector2(500, 30)
	slider_music.value_changed.connect(func(val: float):
		GameState.music_volume = val / 100.0
		_apply_music_volume(val / 100.0)
	)
	add_child(slider_music)

	var lbl_music_val := _lbl("%d%%" % int(GameState.music_volume * 100.0), font, 22, Color(0.8, 0.9, 1.0))
	lbl_music_val.position = Vector2(840, 244)
	lbl_music_val.custom_minimum_size = Vector2(60, 30)
	add_child(lbl_music_val)
	slider_music.value_changed.connect(func(val: float):
		lbl_music_val.text = "%d%%" % int(val)
	)

	# --- Volume SFX ---
	var lbl_sfx := _lbl("Volume SFX", font, 28, Color.WHITE)
	lbl_sfx.position = Vector2(326, 310)
	lbl_sfx.custom_minimum_size = Vector2(300, 36)
	add_child(lbl_sfx)

	var slider_sfx := HSlider.new()
	slider_sfx.min_value = 0.0
	slider_sfx.max_value = 100.0
	slider_sfx.step = 1.0
	slider_sfx.value = GameState.sfx_volume * 100.0
	slider_sfx.position = Vector2(326, 354)
	slider_sfx.custom_minimum_size = Vector2(500, 30)
	slider_sfx.value_changed.connect(func(val: float):
		GameState.sfx_volume = val / 100.0
	)
	add_child(slider_sfx)

	var lbl_sfx_val := _lbl("%d%%" % int(GameState.sfx_volume * 100.0), font, 22, Color(0.8, 0.9, 1.0))
	lbl_sfx_val.position = Vector2(840, 354)
	lbl_sfx_val.custom_minimum_size = Vector2(60, 30)
	add_child(lbl_sfx_val)
	slider_sfx.value_changed.connect(func(val: float):
		lbl_sfx_val.text = "%d%%" % int(val)
	)

	# Bouton RETOUR
	var btn_back := _btn("RETOUR", font, 34)
	btn_back.set_anchors_preset(Control.PRESET_CENTER)
	btn_back.position = Vector2(-100, 160)
	btn_back.custom_minimum_size = Vector2(200, 58)
	btn_back.pressed.connect(func():
		GameState._save()
		Transition.fade_to("res://scenes/main_menu.tscn")
	)
	add_child(btn_back)

func _apply_music_volume(vol: float):
	# Cherche un AudioStreamPlayer nomme MusicPlayer dans l'arbre
	var players := get_tree().get_nodes_in_group("music_player")
	for p in players:
		if p is AudioStreamPlayer:
			p.volume_db = linear_to_db(vol)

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
