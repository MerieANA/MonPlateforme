extends StaticBody2D

const BOUNCE_FORCE := -700.0

var _bounce_time: float = 0.0

func _ready():
	add_to_group("trampoline")

	var col   := CollisionShape2D.new()
	var shape := RectangleShape2D.new()
	shape.size    = Vector2(96, 12)
	col.shape     = shape
	col.position  = Vector2(0, -4)
	add_child(col)

func _physics_process(delta: float):
	if _bounce_time > 0.0:
		_bounce_time -= delta
	queue_redraw()

func _draw():
	var sq: float = 1.0 - clamp(_bounce_time * 2.5, 0.0, 0.52)

	# Cadre metallique (base)
	draw_rect(Rect2(-48, -2, 96, 12), Color(0.42, 0.42, 0.50))
	draw_rect(Rect2(-48, -2, 96,  3), Color(0.65, 0.65, 0.72))  # reflet haut

	# 4 ressorts
	for i in 4:
		var sx: float = -30.0 + float(i) * 20.0
		var sh: float = 14.0 * sq
		draw_rect(Rect2(sx - 3, -2 - sh, 6, sh),      Color(0.62, 0.62, 0.20))
		draw_rect(Rect2(sx - 4, -2 - sh - 2, 8, 3),   Color(0.88, 0.88, 0.30))  # tete ressort

	# Surface du trampoline
	var sy: float = -18.0 * sq
	draw_rect(Rect2(-50, sy - 4, 100, 8), Color(0.82, 0.38, 0.06))
	draw_rect(Rect2(-50, sy - 4,  100, 3), Color(1.0, 0.60, 0.20, 0.55))  # brillance

func activate_bounce():
	_bounce_time = 0.38
	_spawn_particles()

func _spawn_particles():
	var p := CPUParticles2D.new()
	p.global_position        = global_position + Vector2(0, -20)
	p.emitting               = true
	p.one_shot               = true
	p.explosiveness          = 0.9
	p.amount                 = 10
	p.lifetime               = 0.38
	p.initial_velocity_min   = 55.0
	p.initial_velocity_max   = 110.0
	p.spread                 = 65.0
	p.gravity                = Vector2(0, 320)
	p.color                  = Color(0.82, 0.38, 0.06)
	get_parent().add_child(p)
	get_tree().create_timer(0.55).timeout.connect(p.queue_free)
