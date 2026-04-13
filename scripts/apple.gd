extends Area2D

@onready var anim: AnimatedSprite2D = $AnimatedSprite2D

func _ready():
	var frames := SpriteFrames.new()
	_add_anim(frames, "idle",      "res://assets/images/Collectibles/Apple.png",     32, true,  17.0)
	_add_anim(frames, "collected", "res://assets/images/Collectibles/Collected.png", 32, false, 15.0)
	anim.sprite_frames = frames
	anim.scale = Vector2(2.5, 2.5)
	anim.play("idle")
	anim.animation_finished.connect(_on_anim_finished)
	body_entered.connect(_on_body_entered)

func _add_anim(frames: SpriteFrames, n: String, path: String, fw: int, loop: bool, speed: float):
	frames.add_animation(n)
	frames.set_animation_speed(n, speed)
	frames.set_animation_loop(n, loop)
	var tex := load(path)
	for i in tex.get_width() / fw:
		var a := AtlasTexture.new()
		a.atlas = tex
		a.region = Rect2(i * fw, 0, fw, fw)
		frames.add_frame(n, a)

func _on_body_entered(body: Node2D):
	if body.is_in_group("player") and anim.animation != "collected":
		$CollisionShape2D.set_deferred("disabled", true)
		GameState.collect_apple()
		anim.play("collected")
		$CollectSound.play()
		_spawn_particles()
		_spawn_score_popup()

func _spawn_score_popup():
	var popup := Node2D.new()
	popup.set_script(load("res://scripts/score_popup.gd"))
	popup.set("popup_text",  "+10")
	popup.set("popup_color", Color(1.0, 0.92, 0.2))
	popup.global_position = global_position - Vector2(0, 20)
	get_parent().add_child(popup)

func _on_anim_finished():
	if anim.animation == "collected":
		queue_free()

func _spawn_particles():
	var p := CPUParticles2D.new()
	p.position = position
	p.emitting = true
	p.one_shot = true
	p.explosiveness = 0.9
	p.amount = 12
	p.lifetime = 0.5
	p.initial_velocity_min = 60.0
	p.initial_velocity_max = 130.0
	p.spread = 180.0
	p.gravity = Vector2(0.0, 200.0)
	p.color = Color(1.0, 0.25, 0.25)
	get_parent().add_child(p)
	get_tree().create_timer(0.8).timeout.connect(p.queue_free)
