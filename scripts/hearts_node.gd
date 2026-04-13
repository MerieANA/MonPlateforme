extends Node2D

# Dessine 3 coeurs : rouges pleins si vie restante, gris sinon

func _draw():
	var lives: int = GameState.lives
	for i in 3:
		var filled: bool = i < lives
		_draw_heart(Vector2(i * 36, 0), filled)

func _draw_heart(offset: Vector2, filled: bool):
	var pts: PackedVector2Array = PackedVector2Array()
	for i in 24:
		var a: float = float(i) / 24.0 * TAU
		var x: float = 11.0 * pow(sin(a), 3.0)
		var y: float = -11.0 * (0.8125 * cos(a) - 0.3125 * cos(2.0 * a) - 0.125 * cos(3.0 * a) - 0.0625 * cos(4.0 * a))
		pts.append(offset + Vector2(x, y + 8))
	var col: Color = Color(1.0, 0.18, 0.28) if filled else Color(0.4, 0.4, 0.4, 0.6)
	draw_colored_polygon(pts, col)
	var outline_col: Color = Color(0.6, 0.0, 0.1) if filled else Color(0.25, 0.25, 0.25)
	pts.append(pts[0])
	draw_polyline(pts, outline_col, 1.5)
