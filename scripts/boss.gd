extends CharacterBody2D

const GRAVITY        := 1000.0
const PATROL_SPEED   := 60.0
const CHARGE_SPEED   := 280.0
const JUMP_VEL       := -620.0
const STUN_DURATION  := 1.2
const CHARGE_RANGE   := 350.0

enum State { PATROL, CHARGE, JUMP, STUN }

var hp: int = 3
var direction: int = 1
var state: State = State.PATROL
var _state_timer: float = 0.0
var _is_dead: bool = false
var _time: float = 0.0
var _hit_flash: float = 0.0
var _patrol_start: float = 0.0

func _ready():
	add_to_group("snail")
	scale = Vector2(4.0, 4.0)

	var col := CollisionShape2D.new()
	var shape := CapsuleShape2D.new()
	shape.radius = 12.0
	shape.height = 22.0
	col.shape = shape
	col.position = Vector2(0, 4)
	add_child(col)

	_patrol_start = position.x

func _draw():
	var flash_col: float = 1.0
	if _hit_flash > 0.0:
		flash_col = 1.0 if fmod(_hit_flash, 0.12) > 0.06 else 3.0

	# Corps principal de l'escargot boss (grand)
	# Coquille : demi-ellipse
	var shell_pts: PackedVector2Array = PackedVector2Array()
	for i in 17:
		var angle: float = PI * float(i) / 16.0
		shell_pts.append(Vector2(18.0 * cos(PI - angle), -8.0 + 14.0 * sin(PI - angle)))
	draw_colored_polygon(shell_pts, Color(0.6, 0.3, 0.7) * flash_col)

	# Spirale de la coquille
	draw_arc(Vector2(0, -6), 6.0, 0.0, TAU, 16, Color(0.4, 0.15, 0.5) * flash_col, 2.0)
	draw_arc(Vector2(0, -6), 3.0, 0.0, TAU, 12, Color(0.4, 0.15, 0.5) * flash_col, 1.5)

	# Corps bas
	draw_rect(Rect2(-14, 4, 28, 10), Color(0.55, 0.75, 0.35) * flash_col)

	# Tete
	draw_circle(Vector2(direction * 12, 2), 8.0, Color(0.45, 0.68, 0.28) * flash_col)

	# Yeux (antennes)
	draw_circle(Vector2(direction * 14, -5), 3.0, Color(0.1, 0.05, 0.05))
	draw_circle(Vector2(direction * 16, -8), 1.5, Color(1, 1, 1))

	# Indicateur HP
	for i in 3:
		var col_hp := Color(1.0, 0.2, 0.2) if i < hp else Color(0.3, 0.3, 0.3)
		draw_circle(Vector2(-8 + i * 8, -22), 3.0, col_hp)

func _physics_process(delta: float):
	if _is_dead:
		return

	_time += delta
	_state_timer -= delta

	if _hit_flash > 0.0:
		_hit_flash -= delta

	if not is_on_floor():
		velocity.y += GRAVITY * delta

	var player := get_tree().get_first_node_in_group("player")

	match state:
		State.PATROL:
			velocity.x = direction * PATROL_SPEED
			if is_on_wall():
				direction *= -1
			if player != null:
				var dist: float = abs(position.x - player.position.x)
				if dist < CHARGE_RANGE and _state_timer <= 0.0:
					_enter_state(State.CHARGE)

		State.CHARGE:
			if player != null:
				direction = sign(player.position.x - position.x)
				if direction == 0:
					direction = 1
			velocity.x = direction * CHARGE_SPEED
			if _state_timer <= 0.0 or is_on_wall():
				_enter_state(State.JUMP)

		State.JUMP:
			if is_on_floor() and _state_timer <= 0.0:
				velocity.y = JUMP_VEL
				_state_timer = 0.5
			elif is_on_floor() and velocity.y == 0.0:
				_enter_state(State.PATROL)
				_state_timer = 2.0

		State.STUN:
			velocity.x = move_toward(velocity.x, 0.0, 200.0 * delta)
			if _state_timer <= 0.0:
				_enter_state(State.PATROL)

	move_and_slide()
	queue_redraw()

func _enter_state(new_state: State):
	state = new_state
	match new_state:
		State.PATROL:
			_state_timer = 3.0
		State.CHARGE:
			_state_timer = 0.9
		State.JUMP:
			_state_timer = 0.3
		State.STUN:
			_state_timer = STUN_DURATION

# Appele quand le joueur saute dessus
func die():
	if _is_dead:
		return
	hp -= 1
	_hit_flash = 0.5
	_enter_state(State.STUN)

	if hp <= 0:
		_kill()

func _kill():
	if _is_dead:
		return
	_is_dead = true
	set_physics_process(false)
	GameState.score += 50
	GameState.boss_defeated = true
	# Popup score boss
	var popup := Node2D.new()
	popup.set_script(load("res://scripts/score_popup.gd"))
	popup.set("popup_text",  "+50  BOSS!")
	popup.set("popup_color", Color(1.0, 0.3, 0.95))
	popup.global_position = global_position - Vector2(0, 50)
	get_parent().add_child(popup)
	# Slow motion longue
	Engine.time_scale = 0.15
	var timer := get_tree().create_timer(0.6, true, false, true)
	timer.timeout.connect(func(): Engine.time_scale = 1.0)
	_spawn_particles_big()
	await get_tree().create_timer(0.3).timeout
	queue_free()

func _spawn_particles_big():
	for i in 4:
		var p := CPUParticles2D.new()
		p.position = global_position + Vector2(randf_range(-30, 30), randf_range(-20, 10))
		p.emitting = true
		p.one_shot = true
		p.explosiveness = 1.0
		p.amount = 20
		p.lifetime = 0.8
		p.initial_velocity_min = 100.0
		p.initial_velocity_max = 220.0
		p.spread = 180.0
		p.gravity = Vector2(0, 350)
		p.color = Color(0.6 + randf() * 0.4, 0.3, 0.7)
		get_parent().add_child(p)
		get_tree().create_timer(1.2).timeout.connect(p.queue_free)
