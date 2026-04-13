extends CharacterBody2D

const PATROL_SPEED  := 70.0
const FLY_AMPLITUDE := 55.0
const FLY_FREQUENCY := 1.8
const GRAVITY       := 0.0   # Pas de gravite, vole

var direction: int = 1
var _time: float = 0.0
var _base_y: float = 0.0
var _is_dead: bool = false
var _patrol_start: float = 0.0
var _patrol_range: float = 200.0

func _ready():
	add_to_group("snail")
	scale = Vector2(2.5, 2.5)

	var col := CollisionShape2D.new()
	var shape := CapsuleShape2D.new()
	shape.radius = 9.0
	shape.height = 12.0
	col.shape = shape
	add_child(col)

func _draw():
	# Corps noir ovale
	draw_circle(Vector2(0, 0), 8.0, Color(0.15, 0.1, 0.2))

	# Ailes triangulaires gauche
	var wing_l: PackedVector2Array = PackedVector2Array()
	var flap: float = sin(_time * 12.0) * 3.0
	wing_l.append(Vector2(-2, -2))
	wing_l.append(Vector2(-18, -8 + flap))
	wing_l.append(Vector2(-14, 4))
	draw_colored_polygon(wing_l, Color(0.25, 0.15, 0.35, 0.9))

	# Ailes triangulaires droite
	var wing_r: PackedVector2Array = PackedVector2Array()
	wing_r.append(Vector2(2, -2))
	wing_r.append(Vector2(18, -8 + flap))
	wing_r.append(Vector2(14, 4))
	draw_colored_polygon(wing_r, Color(0.25, 0.15, 0.35, 0.9))

	# Yeux rouges
	draw_circle(Vector2(-3, -2), 2.0, Color(1.0, 0.1, 0.1))
	draw_circle(Vector2(3, -2), 2.0, Color(1.0, 0.1, 0.1))

	# Petites oreilles
	var ear_l: PackedVector2Array = PackedVector2Array()
	ear_l.append(Vector2(-6, -8))
	ear_l.append(Vector2(-10, -15))
	ear_l.append(Vector2(-3, -10))
	draw_colored_polygon(ear_l, Color(0.2, 0.1, 0.25))

	var ear_r: PackedVector2Array = PackedVector2Array()
	ear_r.append(Vector2(6, -8))
	ear_r.append(Vector2(10, -15))
	ear_r.append(Vector2(3, -10))
	draw_colored_polygon(ear_r, Color(0.2, 0.1, 0.25))

func _physics_process(delta: float):
	if _is_dead:
		return

	_time += delta

	# Patrouille sinusoidale
	velocity.x = direction * PATROL_SPEED
	position.y = _base_y + sin(_time * FLY_FREQUENCY) * FLY_AMPLITUDE

	move_and_slide()

	# Demi-tour aux bords de patrouille
	if position.x > _patrol_start + _patrol_range:
		direction = -1
	elif position.x < _patrol_start - _patrol_range:
		direction = 1

	queue_redraw()

func _enter_tree():
	_base_y = position.y
	_patrol_start = position.x

func die():
	if _is_dead:
		return
	_is_dead = true
	set_physics_process(false)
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
	p.initial_velocity_max = 170.0
	p.spread = 180.0
	p.gravity = Vector2(0, 250)
	p.color = Color(0.7, 0.2, 1.0)
	get_parent().add_child(p)
	get_tree().create_timer(0.8).timeout.connect(p.queue_free)
