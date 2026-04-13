extends Area2D

@export var type: String = "star"   # "star" | "speed" | "life"

var _time: float = 0.0
var _collected: bool = false

func _ready():
	add_to_group("powerup")

	var col := CollisionShape2D.new()
	var shape := CircleShape2D.new()
	shape.radius = 18.0
	col.shape = shape
	add_child(col)

	body_entered.connect(_on_body_entered)

func _process(delta: float):
	_time += delta
	queue_redraw()

func _draw():
	if _collected:
		return

	var t := _time
	var rotate_angle: float = t * 2.0
	var pulse: float = 1.0 + sin(t * 4.0) * 0.08

	draw_set_transform(Vector2.ZERO, rotate_angle, Vector2(pulse, pulse))

	match type:
		"star":
			_draw_star(Color(1.0, 0.88, 0.1), Color(1.0, 0.55, 0.0))
		"speed":
			_draw_star(Color(0.2, 0.8, 1.0), Color(0.0, 0.4, 0.9))
		"life":
			_draw_heart(Color(1.0, 0.2, 0.3), Color(0.8, 0.05, 0.15))

	draw_set_transform(Vector2.ZERO, 0.0, Vector2.ONE)

func _draw_star(col_inner: Color, col_outer: Color):
	var pts: PackedVector2Array = PackedVector2Array()
	for i in 10:
		var angle: float = (float(i) / 10.0) * TAU - PI * 0.5
		var r: float = 14.0 if i % 2 == 0 else 6.0
		pts.append(Vector2(cos(angle) * r, sin(angle) * r))
	draw_colored_polygon(pts, col_inner)
	# Contour
	pts.append(pts[0])
	draw_polyline(pts, col_outer, 1.5)

func _draw_heart(col_fill: Color, col_outline: Color):
	var pts: PackedVector2Array = PackedVector2Array()
	for i in 32:
		var a: float = float(i) / 32.0 * TAU
		var x: float = 12.0 * pow(sin(a), 3.0)
		var y: float = -12.0 * (0.8125 * cos(a) - 0.3125 * cos(2.0 * a) - 0.125 * cos(3.0 * a) - 0.0625 * cos(4.0 * a))
		pts.append(Vector2(x, y))
	draw_colored_polygon(pts, col_fill)
	pts.append(pts[0])
	draw_polyline(pts, col_outline, 1.5)

func _on_body_entered(body: Node):
	if _collected:
		return
	if not body.is_in_group("player"):
		return
	_collected = true
	body.apply_powerup(type)
	_spawn_particles()
	queue_free()

func _spawn_particles():
	var p := CPUParticles2D.new()
	p.position = global_position
	p.emitting = true
	p.one_shot = true
	p.explosiveness = 0.9
	p.amount = 16
	p.lifetime = 0.6
	p.initial_velocity_min = 60.0
	p.initial_velocity_max = 140.0
	p.spread = 180.0
	p.gravity = Vector2(0, 200)
	p.color = Color(1.0, 0.88, 0.1)
	get_parent().add_child(p)
	get_tree().create_timer(1.0).timeout.connect(p.queue_free)
