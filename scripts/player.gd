extends CharacterBody2D

# --- Constantes ---
const SPEED          := 220.0
const JUMP_VELOCITY  := -530.0
const GRAVITY        := 1000.0
const MAX_JUMPS      := 2
const WALL_SLIDE_MAX := 90.0
const DASH_SPEED     := 520.0
const DASH_DURATION  := 0.16
const DASH_COOLDOWN  := 0.85
const INVINCIBILITY_TIME := 1.5
const SLIDE_SPEED        := 360.0
const SLIDE_DURATION     := 0.32

# --- Etat ---
var start_position: Vector2
var is_dead        := false
var is_invincible  := false
var invincibility_timer := 0.0
var jump_count     := 0
var is_dashing     := false
var dash_timer     := 0.0
var dash_cooldown  := 0.0
var dash_dir       := 1.0
var _shake_time    := 0.0
var _shake_intensity := 0.0
var is_sliding:     bool  = false
var _slide_timer:   float = 0.0
var _slide_dir:     float = 1.0
var _was_on_floor:  bool  = false
var _prev_vel_y:    float = 0.0

# --- Powerup ---
var _star_timer: float = 0.0     # invincibilite etoile
var _speed_timer: float = 0.0    # boost vitesse
var _speed_mult: float = 1.0

@onready var anim:       AnimatedSprite2D = $AnimatedSprite2D
@onready var jump_sound: AudioStreamPlayer = $JumpSound
@onready var death_sound:AudioStreamPlayer = $DeathSound
@onready var cam:        Camera2D          = $Camera2D

func _ready():
	add_to_group("player")
	start_position = position
	_setup_animations()
	_create_shadow()

# ---------------------------------------------------------------
# Shadow
# ---------------------------------------------------------------
func _create_shadow():
	var shadow := Polygon2D.new()
	shadow.position = Vector2(0, 34)
	shadow.z_index = -1
	shadow.color = Color(0, 0, 0, 0.25)

	# Ellipse
	var pts: PackedVector2Array = PackedVector2Array()
	var rx: float = 20.0
	var ry: float = 6.0
	for i in 18:
		var angle: float = float(i) / 18.0 * TAU
		pts.append(Vector2(cos(angle) * rx, sin(angle) * ry))
	shadow.polygon = pts
	add_child(shadow)

# ---------------------------------------------------------------
# Animations
# ---------------------------------------------------------------
func _setup_animations():
	var frames := SpriteFrames.new()
	_add_anim(frames, "idle",   "res://assets/images/Pink Man/Idle (32x32).png",        32, 11.0, true)
	_add_anim(frames, "run",    "res://assets/images/Pink Man/Run (32x32).png",          32, 12.0, true)
	_add_anim(frames, "jump",   "res://assets/images/Pink Man/Jump (32x32).png",         32,  1.0, true)
	_add_anim(frames, "fall",   "res://assets/images/Pink Man/Fall (32x32).png",         32,  1.0, true)
	_add_anim(frames, "dbjump", "res://assets/images/Pink Man/Double Jump (32x32).png",  32, 10.0, true)
	_add_anim(frames, "hit",    "res://assets/images/Pink Man/Hit (32x32).png",          32, 10.0, false)
	_add_anim(frames, "wjump",  "res://assets/images/Pink Man/Wall Jump (32x32).png",    32,  8.0, true)
	anim.sprite_frames = frames
	anim.scale = Vector2(2.5, 2.5)
	anim.play("idle")

func _add_anim(frames: SpriteFrames, n: String, path: String, fw: int, speed: float, loop: bool):
	frames.add_animation(n)
	frames.set_animation_speed(n, speed)
	frames.set_animation_loop(n, loop)
	var tex := load(path)
	for i in tex.get_width() / fw:
		var a := AtlasTexture.new()
		a.atlas = tex
		a.region = Rect2(i * fw, 0, fw, fw)
		frames.add_frame(n, a)

# ---------------------------------------------------------------
# Process
# ---------------------------------------------------------------
func _process(delta: float):
	# Screenshake
	if _shake_time > 0.0:
		_shake_time -= delta
		cam.offset = Vector2(randf_range(-_shake_intensity, _shake_intensity),
							 randf_range(-_shake_intensity, _shake_intensity))
	else:
		cam.offset = Vector2.ZERO

	# Powerup timers
	if _star_timer > 0.0:
		_star_timer -= delta
		# Clignotement doré pendant invincibilité étoile
		modulate = Color(1.0, 0.9, 0.2, 0.7 + sin(Time.get_ticks_msec() * 0.02) * 0.3)
		if _star_timer <= 0.0:
			modulate = Color.WHITE

	if _speed_timer > 0.0:
		_speed_timer -= delta
		_speed_mult = 1.5
		if _speed_timer <= 0.0:
			_speed_mult = 1.0

func _physics_process(delta: float):
	if is_dead:
		return

	# --- Invincibilite (clignotement) ---
	if is_invincible and _star_timer <= 0.0:
		invincibility_timer -= delta
		modulate.a = 0.3 if fmod(invincibility_timer, 0.2) > 0.1 else 1.0
		if invincibility_timer <= 0.0:
			is_invincible = false
			modulate.a = 1.0

	# --- Dash cooldown ---
	if dash_cooldown > 0.0:
		dash_cooldown -= delta

	# --- Dash declenchement ---
	if Input.is_action_just_pressed("dash") and not is_dashing and dash_cooldown <= 0.0 and not is_dead:
		is_dashing = true
		dash_timer = DASH_DURATION
		dash_cooldown = DASH_COOLDOWN
		dash_dir = -1.0 if anim.flip_h else 1.0
		is_sliding = false

	# --- Glissade ---
	if Input.is_action_just_pressed("ui_down") and is_on_floor() and not is_dashing and not is_sliding:
		if abs(velocity.x) > 80.0:
			is_sliding    = true
			_slide_timer  = SLIDE_DURATION
			_slide_dir    = sign(velocity.x)
			_spawn_particles(position + Vector2(0, 28), Color(0.80, 0.74, 0.58), 5)

	# --- Gravite ---
	if not is_on_floor() and not is_dashing:
		velocity.y += GRAVITY * delta

	# --- Wall slide ---
	var wall_sliding := is_on_wall() and not is_on_floor() and velocity.y > 0 and not is_dashing
	if wall_sliding:
		velocity.y = min(velocity.y, WALL_SLIDE_MAX)

	# --- Saut ---
	if Input.is_action_just_pressed("ui_accept"):
		if is_sliding:
			# Saut annule la glissade (technique avancee)
			is_sliding = false
			velocity.y = JUMP_VELOCITY * 0.90
			jump_count = 1
			jump_sound.play()
		elif is_on_floor():
			velocity.y = JUMP_VELOCITY
			jump_count = 1
			jump_sound.play()
		elif is_on_wall() and not is_on_floor():
			# Wall jump
			var n := get_wall_normal()
			velocity = Vector2(n.x * SPEED * 1.3, JUMP_VELOCITY * 0.88)
			jump_count = 1
			anim.flip_h = n.x > 0
			jump_sound.play()
		elif jump_count < MAX_JUMPS:
			# Double saut
			velocity.y = JUMP_VELOCITY * 0.82
			jump_count += 1
			jump_sound.play()
			_spawn_particles(position, Color(0.6, 0.8, 1.0), 6)

	if is_on_floor():
		jump_count = 0

	# --- Deplacement ---
	if is_dashing:
		dash_timer -= delta
		velocity.x = dash_dir * DASH_SPEED
		velocity.y = 0.0
		if dash_timer <= 0.0:
			is_dashing = false
	elif is_sliding:
		_slide_timer -= delta
		velocity.x = _slide_dir * SLIDE_SPEED * max(0.3, _slide_timer / SLIDE_DURATION)
		if _slide_timer <= 0.0:
			is_sliding = false
	else:
		var dir := Input.get_axis("ui_left", "ui_right")
		velocity.x = dir * SPEED * _speed_mult
		if dir != 0.0:
			anim.flip_h = dir < 0.0

	_prev_vel_y = velocity.y
	move_and_slide()
	_check_snail_collision()
	_check_trampoline_collision()

	# --- Particules d'atterrissage ---
	if is_on_floor() and not _was_on_floor and _prev_vel_y > 220.0:
		var intensity: float = clamp(_prev_vel_y / 700.0, 0.3, 1.0)
		_spawn_particles(position + Vector2(0, 30), Color(0.78, 0.72, 0.56, 0.9), int(4 + intensity * 5))
		if _prev_vel_y > 480.0:
			_shake(intensity * 5.0, 0.14)
	_was_on_floor = is_on_floor()

	_update_anim(wall_sliding)

	# Chute dans le vide
	if position.y > 900.0:
		take_damage()

# ---------------------------------------------------------------
# Combat
# ---------------------------------------------------------------
func _check_snail_collision():
	for i in get_slide_collision_count():
		var col := get_slide_collision(i)
		var collider := col.get_collider()
		if collider != null and collider.is_in_group("snail"):
			if col.get_normal().y < -0.7:
				collider.die()
				velocity.y = -400.0
				GameState.increment_combo()
				# Popup score kill
				var pts: int = GameState.combo * 5
				var pop_col: Color = Color(1.0, 0.85, 0.2) if GameState.combo == 1 else Color(1.0, 0.42, 0.1)
				var pop_txt: String = "+%d" % pts
				if GameState.combo > 1:
					pop_txt += "  x%d!" % GameState.combo
				_spawn_score_popup(collider.global_position - Vector2(0, 16), pop_txt, pop_col)
			elif not is_invincible and _star_timer <= 0.0:
				take_damage()

func _check_trampoline_collision():
	for i in get_slide_collision_count():
		var col := get_slide_collision(i)
		var collider := col.get_collider()
		if collider != null and collider.is_in_group("trampoline"):
			if col.get_normal().y < -0.7:
				velocity.y = -700.0
				jump_count = 0
				is_sliding = false
				collider.activate_bounce()
				_shake(5.0, 0.14)
				_spawn_particles(position + Vector2(0, 30), Color(0.82, 0.38, 0.06), 6)
				break

func _spawn_score_popup(pos: Vector2, text: String, color: Color):
	var popup := Node2D.new()
	popup.set_script(load("res://scripts/score_popup.gd"))
	popup.set("popup_text",  text)
	popup.set("popup_color", color)
	popup.global_position = pos
	get_parent().add_child(popup)

func take_damage():
	if is_invincible or is_dead or _star_timer > 0.0:
		return
	GameState.lives -= 1
	death_sound.play()
	_shake(10.0, 0.35)
	_spawn_particles(position, Color(1.0, 0.3, 0.2), 8)
	if GameState.lives <= 0:
		_die()
	else:
		_respawn()

func take_fatal_damage():
	GameState.lives = 0
	_shake(14.0, 0.5)
	_die()

func _respawn():
	is_dead = true
	set_physics_process(false)
	# Flash 3x avant de teleporter
	var tw := create_tween()
	for _i in 3:
		tw.tween_property(self, "modulate:a", 0.0, 0.1)
		tw.tween_property(self, "modulate:a", 1.0, 0.1)
	await tw.finished

	# Teleport
	if GameState.has_checkpoint:
		position = GameState.checkpoint_pos
	else:
		position = start_position

	velocity = Vector2.ZERO
	is_dead = false
	set_physics_process(true)
	is_invincible = true
	invincibility_timer = INVINCIBILITY_TIME
	anim.play("hit")

func _die():
	if is_dead:
		return
	is_dead = true
	set_physics_process(false)
	await get_tree().create_timer(0.7).timeout
	GameState.game_over()

# ---------------------------------------------------------------
# Powerups
# ---------------------------------------------------------------
func apply_powerup(type: String):
	match type:
		"star":
			_star_timer = 5.0
			is_invincible = true
			invincibility_timer = 5.0
		"speed":
			_speed_timer = 5.0
			_speed_mult = 1.5
		"life":
			GameState.lives = min(GameState.lives + 1, 3)

# ---------------------------------------------------------------
# Animation
# ---------------------------------------------------------------
func _update_anim(wall_sliding: bool):
	if anim.animation == "hit" and anim.is_playing():
		return
	# Glissade : personnage aplati
	if is_sliding:
		anim.scale = Vector2(2.5, 1.5)
		anim.flip_h = _slide_dir < 0.0
		anim.play("run")
		return
	else:
		anim.scale = Vector2(2.5, 2.5)
	if is_dashing:
		anim.play("run")
	elif wall_sliding:
		anim.play("wjump")
	elif not is_on_floor():
		anim.play("jump" if velocity.y < 0 else "fall")
	elif abs(velocity.x) > 10:
		anim.play("run")
	else:
		anim.play("idle")

# ---------------------------------------------------------------
# Effets
# ---------------------------------------------------------------
func _shake(intensity: float, duration: float):
	_shake_intensity = intensity
	_shake_time = duration

func _spawn_particles(pos: Vector2, color: Color, amount: int = 10):
	var p := CPUParticles2D.new()
	p.position = pos
	p.emitting = true
	p.one_shot = true
	p.explosiveness = 0.95
	p.amount = amount
	p.lifetime = 0.55
	p.initial_velocity_min = 70.0
	p.initial_velocity_max = 150.0
	p.spread = 180.0
	p.gravity = Vector2(0.0, 280.0)
	p.color = color
	get_parent().add_child(p)
	get_tree().create_timer(0.9).timeout.connect(p.queue_free)
