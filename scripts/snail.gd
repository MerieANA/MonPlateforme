extends CharacterBody2D

const SPEED        := 55.0
const AGGRO_SPEED  := 115.0
const AGGRO_RANGE  := 260.0
const GRAVITY      := 1000.0

@onready var anim: AnimatedSprite2D = $AnimatedSprite2D

var direction := 1

func _ready():
	add_to_group("snail")
	var frames := SpriteFrames.new()
	_add_anim(frames, "walk", "res://assets/images/Snail/Walk (38x24).png", 38, 24, 8.0)
	_add_anim(frames, "idle", "res://assets/images/Snail/Idle (38x24).png", 38, 24, 6.0)
	anim.sprite_frames = frames
	anim.scale = Vector2(2.5, 2.5)
	anim.play("walk")

func _add_anim(frames: SpriteFrames, n: String, path: String, fw: int, fh: int, speed: float):
	frames.add_animation(n)
	frames.set_animation_speed(n, speed)
	frames.set_animation_loop(n, true)
	var tex := load(path)
	for i in tex.get_width() / fw:
		var a := AtlasTexture.new()
		a.atlas = tex
		a.region = Rect2(i * fw, 0, fw, fh)
		frames.add_frame(n, a)

func _physics_process(delta: float):
	if not is_on_floor():
		velocity.y += GRAVITY * delta

	var player := get_tree().get_first_node_in_group("player")
	var speed := SPEED
	var aggroed := false

	if player != null:
		var dist := position.distance_to(player.position)
		if dist < AGGRO_RANGE:
			aggroed = true
			speed = AGGRO_SPEED
			direction = sign(player.position.x - position.x)
			if direction == 0:
				direction = 1

	velocity.x = direction * speed
	move_and_slide()

	# Demi-tour au mur (sauf si en chasse directe)
	if is_on_wall() and not aggroed:
		direction *= -1

	anim.flip_h = direction < 0
	anim.play("walk" if abs(velocity.x) > 5 else "idle")

func die():
	# Slow motion
	Engine.time_scale = 0.15
	var timer := get_tree().create_timer(0.25, true, false, true)
	timer.timeout.connect(func(): Engine.time_scale = 1.0)
	_spawn_particles()
	queue_free()

func _spawn_particles():
	var p := CPUParticles2D.new()
	p.position = position
	p.emitting = true
	p.one_shot = true
	p.explosiveness = 1.0
	p.amount = 10
	p.lifetime = 0.45
	p.initial_velocity_min = 80.0
	p.initial_velocity_max = 170.0
	p.spread = 180.0
	p.gravity = Vector2(0.0, 320.0)
	p.color = Color(0.45, 0.75, 0.3)
	get_parent().add_child(p)
	get_tree().create_timer(0.7).timeout.connect(p.queue_free)
