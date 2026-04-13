extends Node2D

var popup_text:  String = "+10"
var popup_color: Color  = Color(1.0, 0.92, 0.2)

func _ready():
	var font := load("res://assets/fonts/Square-Black.ttf") as Font
	var lbl  := Label.new()
	lbl.text = popup_text
	lbl.add_theme_font_override("font", font)
	lbl.add_theme_font_size_override("font_size", 22)
	lbl.add_theme_color_override("font_color",         popup_color)
	lbl.add_theme_color_override("font_outline_color", Color.BLACK)
	lbl.add_theme_constant_override("outline_size",    4)
	lbl.position = Vector2(-22, -16)
	add_child(lbl)

	var tw := create_tween()
	tw.tween_property(self, "position:y", position.y - 72, 0.78)
	tw.parallel().tween_property(lbl, "modulate:a", 0.0, 0.78).set_delay(0.28)
	tw.tween_callback(queue_free)
