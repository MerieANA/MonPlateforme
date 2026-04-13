extends Area2D

@export var hint_text: String = "Aide ici"

var _triggered: bool = false
var _label_node: Label = null
var _bg_node: ColorRect = null

func _ready():
	var col := CollisionShape2D.new()
	var shape := RectangleShape2D.new()
	shape.size = Vector2(120, 120)
	col.shape = shape
	add_child(col)

	body_entered.connect(_on_body_entered)

func _on_body_entered(body: Node):
	if _triggered:
		return
	if not body.is_in_group("player"):
		return
	_triggered = true
	_show_hint()

func _show_hint():
	var font := load("res://assets/fonts/Square-Black.ttf") as Font

	# Label affiché dans le monde (position relative à ce node)
	var lbl := Label.new()
	lbl.text = hint_text
	lbl.add_theme_font_override("font", font)
	lbl.add_theme_font_size_override("font_size", 20)
	lbl.add_theme_color_override("font_color", Color.WHITE)
	lbl.add_theme_color_override("font_outline_color", Color.BLACK)
	lbl.add_theme_constant_override("outline_size", 3)
	lbl.position = Vector2(-80, -80)
	lbl.custom_minimum_size = Vector2(160, 40)
	lbl.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER

	# Fond bulle de dialogue
	var bg := ColorRect.new()
	bg.color = Color(0.0, 0.0, 0.0, 0.65)
	bg.position = Vector2(-88, -90)
	bg.size = Vector2(176, 52)
	bg.z_index = 10
	add_child(bg)
	add_child(lbl)

	_label_node = lbl
	_bg_node = bg

	# Disparait apres 3 secondes
	var tw := create_tween()
	tw.tween_interval(2.5)
	tw.tween_property(lbl, "modulate:a", 0.0, 0.5)
	tw.parallel().tween_property(bg, "modulate:a", 0.0, 0.5)
	tw.tween_callback(func():
		lbl.queue_free()
		bg.queue_free()
	)
