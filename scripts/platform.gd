extends StaticBody2D

@export var width: float  = 400.0
@export var height: float = 32.0

const TILE       := 16
const TILE_SCALE := 2.0   # 16px -> 32px
const TILE_PX    := TILE * TILE_SCALE   # 32px affiches

func _ready():
	var shape := $CollisionShape2D.shape.duplicate() as RectangleShape2D
	$CollisionShape2D.shape = shape
	shape.size = Vector2(width, height)
	_build_tiles()

func _build_tiles():
	var terrain := load("res://assets/images/Tilemap/Terrain (16x16).png") as Texture2D
	var hw := width  * 0.5
	var hh := height * 0.5

	# Colonnes de tuiles
	var cols := int(ceil(width / TILE_PX))

	for col in cols:
		var x := -hw + col * TILE_PX

		# --- Rangee herbe (haut) ---
		var tx := _tile_x(col, cols)   # 0=gauche, 1=milieu, 2=droite
		_place(terrain, x, -hh, tx, 0)

		# --- Rangees de terre (corps) ---
		var dirt_rows := int(height / TILE_PX) - 1
		for row in max(1, dirt_rows):
			var ty := 1 if row < dirt_rows - 1 else 2
			_place(terrain, x, -hh + (row + 1) * TILE_PX, tx, ty)

	queue_redraw()

func _tile_x(col: int, total: int) -> int:
	if total == 1: return 1
	if col == 0: return 0
	if col == total - 1: return 2
	return 1

func _place(terrain: Texture2D, x: float, y: float, tx: int, ty: int):
	var atlas := AtlasTexture.new()
	atlas.atlas = terrain
	atlas.region = Rect2(tx * TILE, ty * TILE, TILE, TILE)
	var s := Sprite2D.new()
	s.texture = atlas
	s.centered = false
	s.position = Vector2(x, y)
	s.scale    = Vector2(TILE_SCALE, TILE_SCALE)
	add_child(s)

func _draw():
	var hw := width  * 0.5
	var hh := height * 0.5
	# Ombre legere sur les bords pour donner du relief
	draw_rect(Rect2(-hw, hh - 3,  width, 3),  Color(0, 0, 0, 0.25))
	draw_rect(Rect2(-hw, -hh, 2,  height),     Color(1, 1, 1, 0.08))
	draw_rect(Rect2(hw - 2, -hh, 2, height),   Color(0, 0, 0, 0.18))
