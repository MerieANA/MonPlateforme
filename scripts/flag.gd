extends Area2D

@onready var anim: AnimatedSprite2D = $AnimatedSprite2D

var triggered := false

func _ready():
	var frames := SpriteFrames.new()
	frames.add_animation("idle")
	frames.set_animation_speed("idle", 8.0)
	frames.set_animation_loop("idle", true)
	var tex := load("res://assets/images/Tilemap/Checkpoint (Flag Idle)(64x64).png")
	for i in tex.get_width() / 64:
		var a := AtlasTexture.new()
		a.atlas = tex
		a.region = Rect2(i * 64, 0, 64, 64)
		frames.add_frame("idle", a)
	anim.sprite_frames = frames
	anim.scale = Vector2(2.0, 2.0)
	anim.play("idle")
	body_entered.connect(_on_body_entered)

func _on_body_entered(body: Node2D):
	if body.is_in_group("player") and not triggered:
		triggered = true
		await get_tree().create_timer(0.5).timeout
		GameState.level_complete()
