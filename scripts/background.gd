extends Node2D

var texture_path: String = "res://assets/images/Background/Blue.png"

var _clouds: Array = []

# Couleurs de base selon le fond
const BG_COLORS := {
	"Blue":  {"dark": Color(0.30, 0.42, 0.65), "mid": Color(0.48, 0.62, 0.85), "sky": Color(0.20, 0.30, 0.55)},
	"Brown": {"dark": Color(0.28, 0.18, 0.10), "mid": Color(0.42, 0.28, 0.16), "sky": Color(0.18, 0.12, 0.08)},
	"Gray":  {"dark": Color(0.22, 0.22, 0.28), "mid": Color(0.36, 0.37, 0.44), "sky": Color(0.14, 0.14, 0.20)},
	"Green": {"dark": Color(0.12, 0.28, 0.14), "mid": Color(0.20, 0.42, 0.22), "sky": Color(0.08, 0.18, 0.10)},
}

var _bg_key: String = "Blue"
var _col_dark: Color = Color(0.30, 0.42, 0.65)
var _col_mid:  Color = Color(0.48, 0.62, 0.85)
var _col_sky:  Color = Color(0.20, 0.30, 0.55)

func _ready():
	# Detecte la couleur selon le chemin du fichier
	for key in BG_COLORS:
		if texture_path.contains(key):
			_bg_key = key
			break
	_col_dark = BG_COLORS[_bg_key]["dark"]
	_col_mid  = BG_COLORS[_bg_key]["mid"]
	_col_sky  = BG_COLORS[_bg_key]["sky"]

	var tex := load(texture_path) as Texture2D
	var tw: int = tex.get_width()
	var th: int = tex.get_height()

	# Couverture large : de tres loin a gauche jusqu'a 5000
	var x_start: int = -tw * 5
	var x_end:   int = 5000
	var y_start: int = -1500
	var y_end:   int = 1500

	# Couche sombre (arriere-plan, sous-exposee)
	for x in range(x_start, x_end, tw):
		for y in range(y_start, y_end, th):
			var s := Sprite2D.new()
			s.texture  = tex
			s.centered = true
			s.position = Vector2(x + tw * 0.5, y + th * 0.5)
			s.modulate = _col_dark
			s.z_index  = -3
			add_child(s)

	# Couche principale (normale)
	for x in range(x_start, x_end, tw):
		for y in range(y_start, y_end, th):
			var s := Sprite2D.new()
			s.texture  = tex
			s.centered = true
			s.position = Vector2(x + tw * 0.5, y + th * 0.5)
			s.modulate = _col_mid
			s.z_index  = -2
			add_child(s)

	_init_clouds()

func _init_clouds():
	var rng := RandomNumberGenerator.new()
	rng.randomize()
	var count: int = rng.randi_range(6, 10)
	for _i in count:
		var cx: float  = rng.randf_range(-400.0, 3500.0)
		var cy: float  = rng.randf_range(-350.0,   80.0)
		var spd: float = rng.randf_range(10.0, 30.0)
		var sc: float  = rng.randf_range(0.8, 1.8)
		var circles: Array = []
		var nc: int = rng.randi_range(3, 6)
		for j in nc:
			circles.append({
				"offset": Vector2(j * 30.0 * sc - nc * 15.0 * sc, rng.randf_range(-14.0, 0.0) * sc),
				"radius": rng.randf_range(20.0, 35.0) * sc,
			})
		_clouds.append({"pos": Vector2(cx, cy), "speed": spd, "circles": circles})

func _process(delta: float):
	for cloud in _clouds:
		cloud["pos"].x -= cloud["speed"] * delta
		if cloud["pos"].x < -500.0:
			cloud["pos"].x = 3500.0
			cloud["pos"].y = randf_range(-350.0, 80.0)
	queue_redraw()

func _draw():
	for cloud in _clouds:
		var pos: Vector2 = cloud["pos"]
		# Ombre legere du nuage
		for circle_data in cloud["circles"]:
			var off: Vector2    = circle_data["offset"]
			var radius: float   = circle_data["radius"]
			draw_circle(pos + off + Vector2(3, 5), radius * 0.9, Color(0, 0, 0, 0.07))
		# Nuage blanc
		for circle_data in cloud["circles"]:
			var off: Vector2    = circle_data["offset"]
			var radius: float   = circle_data["radius"]
			draw_circle(pos + off, radius, Color(1.0, 1.0, 1.0, 0.30))
		# Reflet interne (plus clair au-dessus)
		for circle_data in cloud["circles"]:
			var off: Vector2    = circle_data["offset"]
			var radius: float   = circle_data["radius"]
			draw_circle(pos + off + Vector2(0, -radius * 0.25), radius * 0.55, Color(1.0, 1.0, 1.0, 0.12))
