extends Area2D

var _activated: bool = false
var _anim: AnimatedSprite2D

func _ready():
	add_to_group("checkpoint")

	# Collision shape
	var col := CollisionShape2D.new()
	var shape := RectangleShape2D.new()
	shape.size = Vector2(40, 64)
	col.shape = shape
	add_child(col)

	# AnimatedSprite2D
	_anim = AnimatedSprite2D.new()
	var frames := SpriteFrames.new()

	# Idle animation (flag image)
	frames.add_animation("idle")
	frames.set_animation_speed("idle", 8.0)
	frames.set_animation_loop("idle", true)
	var tex := load("res://assets/images/Tilemap/Checkpoint (Flag Idle)(64x64).png") as Texture2D
	if tex:
		var frame_w: int = 64
		var frame_count: int = tex.get_width() / frame_w
		for i in frame_count:
			var a := AtlasTexture.new()
			a.atlas = tex
			a.region = Rect2(i * frame_w, 0, frame_w, 64)
			frames.add_frame("idle", a)

	# Activated animation (same frames but tinted)
	frames.add_animation("active")
	frames.set_animation_speed("active", 10.0)
	frames.set_animation_loop("active", true)
	if tex:
		var frame_w: int = 64
		var frame_count: int = tex.get_width() / frame_w
		for i in frame_count:
			var a := AtlasTexture.new()
			a.atlas = tex
			a.region = Rect2(i * frame_w, 0, frame_w, 64)
			frames.add_frame("active", a)

	_anim.sprite_frames = frames
	_anim.scale = Vector2(1.5, 1.5)
	_anim.play("idle")
	add_child(_anim)

	body_entered.connect(_on_body_entered)

func _on_body_entered(body: Node):
	if _activated:
		return
	if not body.is_in_group("player"):
		return
	_activated = true
	GameState.checkpoint_pos = global_position
	GameState.has_checkpoint = true
	_anim.modulate = Color(0.4, 1.0, 0.5)
	_anim.play("active")
	# Effet visuel bref
	var tw := create_tween()
	tw.tween_property(_anim, "scale", Vector2(2.0, 2.0), 0.12)
	tw.tween_property(_anim, "scale", Vector2(1.5, 1.5), 0.12)
	# Particules de confirmation
	_spawn_particles()

func _spawn_particles():
	var p := CPUParticles2D.new()
	p.position = Vector2.ZERO
	p.emitting = true
	p.one_shot = true
	p.explosiveness = 0.9
	p.amount = 14
	p.lifetime = 0.6
	p.initial_velocity_min = 60.0
	p.initial_velocity_max = 130.0
	p.spread = 180.0
	p.gravity = Vector2(0, 200)
	p.color = Color(0.3, 1.0, 0.5)
	add_child(p)
	get_tree().create_timer(1.0).timeout.connect(p.queue_free)
