extends Node2D

const LEVELS := {
	1: {
		"bg": "res://assets/images/Background/Blue.png",
		"music_pitch": 1.0,
		"player_start": Vector2(100, 480),
		"platforms": [
			{"pos": Vector2(400,  560), "w": 700.0},
			{"pos": Vector2(1150, 560), "w": 500.0},
			{"pos": Vector2(1800, 560), "w": 600.0},
			{"pos": Vector2(260,  458), "w": 320.0},
			{"pos": Vector2(540,  370), "w": 280.0},
			{"pos": Vector2(820,  290), "w": 280.0},
			{"pos": Vector2(1110, 210), "w": 320.0},
			{"pos": Vector2(1420, 260), "w": 260.0},
			{"pos": Vector2(1680, 175), "w": 340.0},
		],
		"moving_platforms": [
			{"pos": Vector2(690, 420), "w": 180.0, "dist": 110.0, "speed": 1.3, "vertical": false},
			{"pos": Vector2(970, 340), "w": 160.0, "dist": 90.0,  "speed": 1.6, "vertical": true},
		],
		"apples": [
			Vector2(260, 415), Vector2(540, 327), Vector2(820, 247),
			Vector2(1110, 165), Vector2(1420, 217),
		],
		"snails": [Vector2(510, 350), Vector2(1090, 193)],
		"mushrooms": [Vector2(750, 270)],
		"bats": [],
		"spikes": [
			{"pos": Vector2(870, 560), "count": 3},
			{"pos": Vector2(1480, 560), "count": 4},
		],
		"checkpoints": [Vector2(900, 246)],
		"powerups": [
			{"pos": Vector2(1680, 140), "type": "life"},
		],
		"trampolines": [],
		"flag": Vector2(1730, 98),
		"hints": [
			{"x": 150, "text": "ESPACE = Sauter"},
			{"x": 550, "text": "Double-saut !"},
			{"x": 680, "text": "Saute sur les ennemis !"},
			{"x": 820, "text": "X = Dash !"},
		],
	},
	2: {
		"bg": "res://assets/images/Background/Brown.png",
		"music_pitch": 0.9,
		"player_start": Vector2(80, 390),
		"platforms": [
			{"pos": Vector2(80,  440), "w": 200.0},
			{"pos": Vector2(340, 368), "w": 180.0},
			{"pos": Vector2(580, 296), "w": 200.0},
			{"pos": Vector2(830, 235), "w": 160.0},
			{"pos": Vector2(1055,296), "w": 180.0},
			{"pos": Vector2(1285,215), "w": 200.0},
			{"pos": Vector2(1530,145), "w": 180.0},
			{"pos": Vector2(1755,205), "w": 160.0},
			{"pos": Vector2(1980,140), "w": 220.0},
		],
		"moving_platforms": [
			{"pos": Vector2(460, 340), "w": 160.0, "dist": 130.0, "speed": 1.4, "vertical": false},
			{"pos": Vector2(1165,260), "w": 150.0, "dist": 100.0, "speed": 1.8, "vertical": true},
			{"pos": Vector2(1640,175), "w": 150.0, "dist": 120.0, "speed": 1.5, "vertical": false},
		],
		"apples": [
			Vector2(80, 397), Vector2(340, 325), Vector2(580, 253),
			Vector2(830, 192), Vector2(1055, 253), Vector2(1285, 172),
			Vector2(1530, 102), Vector2(1980, 97),
			Vector2(590, 55),   # bonus trampoline
		],
		"snails": [Vector2(320, 350), Vector2(810, 218), Vector2(1265, 198)],
		"mushrooms": [Vector2(560, 276), Vector2(1510, 125)],
		"bats": [Vector2(1040, 250), Vector2(1730, 160)],
		"spikes": [
			{"pos": Vector2(710, 700), "count": 5},
			{"pos": Vector2(1400, 700), "count": 4},
			{"pos": Vector2(1870, 700), "count": 4},
		],
		"checkpoints": [Vector2(1060, 252)],
		"powerups": [
			{"pos": Vector2(830, 200), "type": "speed"},
			{"pos": Vector2(1960, 105), "type": "star"},
		],
		"trampolines": [Vector2(590, 278)],
		"flag": Vector2(2040, 63),
		"hints": [],
	},
	3: {
		"bg": "res://assets/images/Background/Gray.png",
		"music_pitch": 1.1,
		"player_start": Vector2(80, 490),
		"platforms": [
			{"pos": Vector2(320,  548), "w": 500.0},
			{"pos": Vector2(210,  458), "w": 200.0},
			{"pos": Vector2(440,  376), "w": 160.0},
			{"pos": Vector2(650,  295), "w": 150.0},
			{"pos": Vector2(855,  356), "w": 180.0},
			{"pos": Vector2(1065, 275), "w": 160.0},
			{"pos": Vector2(1310, 548), "w": 420.0},
			{"pos": Vector2(1250, 458), "w": 160.0},
			{"pos": Vector2(1490, 375), "w": 180.0},
			{"pos": Vector2(1715, 295), "w": 160.0},
			{"pos": Vector2(1940, 215), "w": 200.0},
			{"pos": Vector2(2190, 143), "w": 220.0},
		],
		"moving_platforms": [
			{"pos": Vector2(1180, 380), "w": 150.0, "dist": 100.0, "speed": 1.6, "vertical": false},
			{"pos": Vector2(1825, 250), "w": 140.0, "dist": 110.0, "speed": 2.0, "vertical": true},
			{"pos": Vector2(2090, 170), "w": 140.0, "dist": 130.0, "speed": 1.8, "vertical": false},
		],
		"apples": [
			Vector2(210, 415), Vector2(440, 333), Vector2(650, 252),
			Vector2(855, 313), Vector2(1065, 232), Vector2(1250, 415),
			Vector2(1490, 332), Vector2(1715, 252), Vector2(1940, 172),
			Vector2(2190, 100),
			Vector2(215, 198),  # bonus trampoline
		],
		"snails": [
			Vector2(420, 358), Vector2(835, 338),
			Vector2(1230, 440), Vector2(1695, 278), Vector2(1920, 198),
		],
		"mushrooms": [Vector2(630, 275), Vector2(1470, 355)],
		"bats": [Vector2(1050, 255), Vector2(1700, 255)],
		"spikes": [
			{"pos": Vector2(545, 295), "count": 3},
			{"pos": Vector2(960, 540), "count": 4},
			{"pos": Vector2(1375, 548), "count": 3},
			{"pos": Vector2(2090, 143), "count": 3},
		],
		"checkpoints": [Vector2(1315, 514)],
		"powerups": [
			{"pos": Vector2(1065, 240), "type": "speed"},
			{"pos": Vector2(2190, 108), "type": "star"},
		],
		"trampolines": [Vector2(215, 440)],
		"boss": Vector2(2100, 510),
		"flag": Vector2(2250, 66),
		"hints": [],
	},
	4: {
		"bg": "res://assets/images/Background/Green.png",
		"music_pitch": 0.88,
		"player_start": Vector2(80, 490),
		"platforms": [
			{"pos": Vector2(250,  560), "w": 380.0},
			{"pos": Vector2(620,  490), "w": 160.0},
			{"pos": Vector2(860,  415), "w": 140.0},
			{"pos": Vector2(1090, 340), "w": 150.0},
			{"pos": Vector2(1325, 265), "w": 140.0},
			{"pos": Vector2(1555, 340), "w": 150.0},
			{"pos": Vector2(1790, 425), "w": 160.0},
			{"pos": Vector2(2020, 345), "w": 150.0},
			{"pos": Vector2(2255, 265), "w": 160.0},
			{"pos": Vector2(2510, 185), "w": 200.0},
		],
		"moving_platforms": [
			{"pos": Vector2(540,  460), "w": 120.0, "dist": 100.0, "speed": 1.5, "vertical": false},
			{"pos": Vector2(1200, 300), "w": 130.0, "dist":  75.0, "speed": 2.0, "vertical": true},
			{"pos": Vector2(1695, 375), "w": 130.0, "dist": 100.0, "speed": 1.8, "vertical": false},
			{"pos": Vector2(2375, 225), "w": 130.0, "dist":  80.0, "speed": 2.1, "vertical": true},
		],
		"apples": [
			Vector2(250, 517),  Vector2(620, 447),  Vector2(860, 372),
			Vector2(1090, 297), Vector2(1325, 222), Vector2(1555, 297),
			Vector2(1790, 382), Vector2(2020, 302), Vector2(2255, 222),
			Vector2(2510, 142),
			Vector2(870, 152),  # bonus trampoline
		],
		"snails": [
			Vector2(600, 472), Vector2(840, 397), Vector2(1070, 322),
			Vector2(1770, 407), Vector2(2490, 167),
		],
		"mushrooms": [
			Vector2(1305, 247), Vector2(1535, 322), Vector2(2000, 327),
		],
		"bats": [
			Vector2(735, 355), Vector2(1180, 225), Vector2(1640, 290),
			Vector2(1940, 310), Vector2(2340, 230),
		],
		"spikes": [
			{"pos": Vector2(380,  544), "count": 3},
			{"pos": Vector2(1380, 700), "count": 6},
			{"pos": Vector2(2160, 700), "count": 6},
		],
		"checkpoints": [Vector2(1325, 231)],
		"powerups": [
			{"pos": Vector2(1090, 307), "type": "speed"},
			{"pos": Vector2(2510, 152), "type": "star"},
		],
		"trampolines": [Vector2(870, 397)],
		"flag": Vector2(2565, 108),
		"hints": [],
	},
	5: {
		"bg": "res://assets/images/Background/Blue.png",
		"music_pitch": 1.25,
		"player_start": Vector2(80, 490),
		"platforms": [
			{"pos": Vector2(260,  560), "w": 440.0},
			{"pos": Vector2(670,  485), "w": 150.0},
			{"pos": Vector2(890,  405), "w": 140.0},
			{"pos": Vector2(1100, 325), "w": 150.0},
			{"pos": Vector2(1305, 248), "w": 140.0},
			{"pos": Vector2(1510, 175), "w": 150.0},
			{"pos": Vector2(1710, 255), "w": 140.0},
			{"pos": Vector2(1900, 175), "w": 150.0},
			{"pos": Vector2(2250, 560), "w": 480.0},
			{"pos": Vector2(2640, 485), "w": 160.0},
			{"pos": Vector2(2850, 400), "w": 150.0},
			{"pos": Vector2(3050, 315), "w": 150.0},
			{"pos": Vector2(3250, 230), "w": 160.0},
			{"pos": Vector2(3450, 148), "w": 200.0},
		],
		"moving_platforms": [
			{"pos": Vector2(580,  455), "w": 130.0, "dist":  90.0, "speed": 1.6, "vertical": false},
			{"pos": Vector2(995,  365), "w": 130.0, "dist":  80.0, "speed": 1.9, "vertical": true},
			{"pos": Vector2(1605, 215), "w": 130.0, "dist":  80.0, "speed": 2.2, "vertical": true},
			{"pos": Vector2(2740, 440), "w": 130.0, "dist":  85.0, "speed": 2.0, "vertical": false},
			{"pos": Vector2(3145, 270), "w": 130.0, "dist":  85.0, "speed": 2.3, "vertical": true},
		],
		"apples": [
			Vector2(260, 517),  Vector2(670, 442),  Vector2(890, 362),
			Vector2(1100, 282), Vector2(1305, 205), Vector2(1510, 132),
			Vector2(1710, 212), Vector2(1900, 132), Vector2(2640, 442),
			Vector2(2850, 357), Vector2(3050, 272), Vector2(3450, 105),
			Vector2(1110, 62),  # bonus trampoline 1
			Vector2(2650, 222), # bonus trampoline 2
		],
		"snails": [
			Vector2(240, 517),  Vector2(650, 462),  Vector2(870, 382),
			Vector2(1080, 302), Vector2(2620, 462), Vector2(3430, 125),
		],
		"mushrooms": [
			Vector2(1285, 225), Vector2(1690, 232), Vector2(3030, 292),
		],
		"bats": [
			Vector2(780, 350),  Vector2(1190, 250), Vector2(1800, 140),
			Vector2(2830, 360), Vector2(3230, 200),
		],
		"spikes": [
			{"pos": Vector2(400,  544), "count": 3},
			{"pos": Vector2(1150, 700), "count": 6},
			{"pos": Vector2(1820, 700), "count": 5},
			{"pos": Vector2(2460, 544), "count": 4},
		],
		"checkpoints": [Vector2(1305, 214), Vector2(2640, 451)],
		"powerups": [
			{"pos": Vector2(1510, 142), "type": "speed"},
			{"pos": Vector2(3450, 115), "type": "star"},
		],
		"trampolines": [Vector2(1110, 307), Vector2(2650, 467)],
		"boss": Vector2(2200, 500),
		"flag": Vector2(3505, 71),
		"hints": [],
	},
}

var _platform_scene        = preload("res://scenes/platform.tscn")
var _trampoline_scene      = preload("res://scenes/trampoline.tscn")
var _apple_scene           = preload("res://scenes/apple.tscn")
var _snail_scene           = preload("res://scenes/snail.tscn")
var _flag_scene            = preload("res://scenes/flag.tscn")
var _player_scene          = preload("res://scenes/player.tscn")
var _moving_platform_scene = preload("res://scenes/moving_platform.tscn")
var _spike_scene           = preload("res://scenes/spike.tscn")
var _mushroom_scene        = preload("res://scenes/mushroom.tscn")
var _bat_scene             = preload("res://scenes/bat.tscn")
var _boss_scene            = preload("res://scenes/boss.tscn")
var _powerup_scene         = preload("res://scenes/powerup.tscn")
var _checkpoint_scene      = preload("res://scenes/checkpoint.tscn")
var _hint_scene            = preload("res://scenes/tutorial_hint.tscn")
var _pause_scene           = preload("res://scenes/pause_menu.tscn")

var _music: AudioStreamPlayer

func _ready():
	var data: Dictionary = LEVELS[GameState.current_level]
	GameState.total_apples = data["apples"].size()
	GameState.start_level()

	# Background parallax
	var bg := Node2D.new()
	bg.set_script(load("res://scripts/background.gd"))
	bg.z_index = -10
	bg.set("texture_path", data["bg"])
	add_child(bg)

	# Plateformes statiques
	for p in data["platforms"]:
		var plat := _platform_scene.instantiate()
		plat.position = p["pos"]
		plat.set("width", p.get("w", 400.0))
		add_child(plat)

	# Plateformes mobiles
	for p in data.get("moving_platforms", []):
		var mp := _moving_platform_scene.instantiate()
		mp.position = p["pos"]
		mp.set("width",         p.get("w", 200.0))
		mp.set("move_distance", p.get("dist", 120.0))
		mp.set("move_speed",    p.get("speed", 1.4))
		mp.set("vertical",      p.get("vertical", false))
		add_child(mp)

	# Piques
	for sp in data.get("spikes", []):
		var spike := _spike_scene.instantiate()
		spike.position = sp["pos"]
		spike.set("count", sp.get("count", 4))
		add_child(spike)

	# Pommes
	for pos in data["apples"]:
		var apple := _apple_scene.instantiate()
		apple.position = pos
		add_child(apple)

	# Escargots
	for pos in data["snails"]:
		var snail := _snail_scene.instantiate()
		snail.position = pos
		add_child(snail)

	# Champignons
	for pos in data.get("mushrooms", []):
		var mush := _mushroom_scene.instantiate()
		mush.position = pos
		add_child(mush)

	# Chauves-souris
	for pos in data.get("bats", []):
		var bat := _bat_scene.instantiate()
		bat.position = pos
		add_child(bat)

	# Checkpoints
	for pos in data.get("checkpoints", []):
		var cp := _checkpoint_scene.instantiate()
		cp.position = pos
		add_child(cp)

	# Powerups
	for pu_data in data.get("powerups", []):
		var pu := _powerup_scene.instantiate()
		pu.position = pu_data["pos"]
		pu.set("type", pu_data.get("type", "star"))
		add_child(pu)

	# Hints tutoriels (niveau 1)
	for hint_data in data.get("hints", []):
		var hint := _hint_scene.instantiate()
		var hint_y: float = data["player_start"].y
		hint.position = Vector2(hint_data["x"], hint_y)
		hint.set("hint_text", hint_data["text"])
		add_child(hint)

	# Trampolines
	for pos in data.get("trampolines", []):
		var tr := _trampoline_scene.instantiate()
		tr.position = pos
		add_child(tr)

	# Boss (niveau 3)
	if "boss" in data:
		var boss := _boss_scene.instantiate()
		boss.position = data["boss"]
		add_child(boss)

	# Drapeau
	var flag := _flag_scene.instantiate()
	flag.position = data["flag"]
	add_child(flag)

	# Joueur (en dernier pour etre au-dessus)
	var player := _player_scene.instantiate()
	player.position = data["player_start"]
	add_child(player)

	# Menu pause (injecté dynamiquement)
	var pause := _pause_scene.instantiate()
	add_child(pause)

	# Musique
	_music = AudioStreamPlayer.new()
	_music.add_to_group("music_player")
	var music_stream := load("res://assets/sounds/music.ogg") as AudioStream
	if music_stream:
		_music.stream = music_stream
		_music.volume_db = linear_to_db(GameState.music_volume)
		_music.pitch_scale = float(data.get("music_pitch", 1.0))
		_music.autoplay = true
		add_child(_music)
