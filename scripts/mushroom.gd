extends CharacterBody2D

const SPEED        := 45.0
const GRAVITY      := 1000.0
const JUMP_VEL     := -520.0
const JUMP_INTERVAL := 2.0

var direction: int = 1
var _jump_timer: float = 0.0
var _is_dead: bool = false

func _ready():
	add_to_group("snail")
	scale = Vector2(2.5, 2.5)

	# CollisionShape
	var col := CollisionShape2D.new()
	var shape := CapsuleShape2D.new()
	shape.radius = 10.0
	shape.height = 18.0
	col.shape = shape
	col.position = Vector2(0, 2)
	add_child(col)

func _draw():
	# Pied blanc (rectangle arrondi)
	draw_rect(Rect2(-10, 4, 20, 12), Color(0.95, 0.92, 0.85))

	# Chapeau demi-cercle rouge
	var pts: PackedVector2Array = PackedVector2Array()
	var cx: float = 0.0
	var cy: float = 2.0
	var rx: float = 13.0
	var ry: float = 14.0
	for i in 13:
		var angle: float = PI * float(i) / 12.0
		pts.append(Vector2(cx + rx * cos(PI - angle), cy + ry * sin(PI - angle)))
	draw_colored_polygon(pts, Color(0.85, 0.15, 0.1))

	# Pois blancs
	draw_circle(Vector2(-5, -6), 2.5, Color(1, 1, 1, 0.9))
	draw_circle(Vector2(5, -6), 2.5, Color(1, 1, 1, 0.9))
	draw_circle(Vector2(0, -11), 2.0, Color(1, 1, 1, 0.9))

	# Yeux
	draw_circle(Vector2(-4, 2), 2.0, Color(0.1, 0.05, 0.05))
	draw_circle(Vector2(4, 2), 2.0, Color(0.1, 0.05, 0.05))

func _physics_process(delta: float):
	if _is_dead:
		return

	if not is_on_floor():
		velocity.y += GRAVITY * delta

	_jump_timer -= delta
	if _jump_timer <= 0.0 and is_on_floor():
		velocity.y = JUMP_VEL
		_jump_timer = JUMP_INTERVAL

	velocity.x = direction * SPEED
	move_and_slide()

	if is_on_wall():
		direction *= -1

	queue_redraw()

func die():
	if _is_dead:
		return
	_is_dead = true
	set_physics_process(false)
	# Slow motion
	Engine.time_scale = 0.15
	var timer := get_tree().create_timer(0.25, true, false, true)
	timer.timeout.connect(func(): Engine.time_scale = 1.0)
	_spawn_particles()
	queue_free()

func _spawn_particles():
	var p := CPUParticles2D.new()
	p.position = global_position
	p.emitting = true
	p.one_shot = true
	p.explosiveness = 1.0
	p.amount = 14
	p.lifetime = 0.5
	p.initial_velocity_min = 80.0
	p.initial_velocity_max = 180.0
	p.spread = 180.0
	p.gravity = Vector2(0, 300)
	p.color = Color(1.0, 0.45, 0.1)
	get_parent().add_child(p)
	get_tree().create_timer(0.8).timeout.connect(p.queue_free)
