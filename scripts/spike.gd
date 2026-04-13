extends Area2D

@export var count: int = 4

func _ready():
	add_to_group("spike")
	body_entered.connect(func(body: Node2D):
		if body.is_in_group("player"):
			body.take_fatal_damage()
	)
	# Forme de collision adaptee au nombre de piques
	var shape := $CollisionShape2D.shape.duplicate() as RectangleShape2D
	$CollisionShape2D.shape = shape
	shape.size = Vector2(count * 20.0, 22.0)
	queue_redraw()

func _draw():
	var w := count * 20.0
	var start_x := -w * 0.5
	for i in count:
		var cx := start_x + i * 20.0 + 10.0
		draw_colored_polygon(PackedVector2Array([
			Vector2(cx - 9.0, 11.0),
			Vector2(cx,       -14.0),
			Vector2(cx + 9.0, 11.0),
		]), Color(0.78, 0.15, 0.15))
		draw_colored_polygon(PackedVector2Array([
			Vector2(cx - 7.0, 11.0),
			Vector2(cx,       -10.0),
			Vector2(cx + 7.0, 11.0),
		]), Color(0.95, 0.3, 0.3))
