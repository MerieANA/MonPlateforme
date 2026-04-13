extends AnimatableBody2D

@export var width: float = 220.0
@export var height: float = 32.0
@export var move_distance: float = 140.0
@export var move_speed: float = 1.4
@export var vertical: bool = false
@export var color: Color = Color(0.25, 0.65, 0.9)

var _start_pos: Vector2
var _time: float = 0.0

func _ready():
	sync_to_physics = false
	_start_pos = position
	var shape := $CollisionShape2D.shape.duplicate() as RectangleShape2D
	$CollisionShape2D.shape = shape
	shape.size = Vector2(width, height)
	queue_redraw()

func _physics_process(delta: float):
	_time += delta
	var offset := sin(_time * move_speed) * move_distance
	var target := _start_pos + (Vector2(0, offset) if vertical else Vector2(offset, 0))
	move_and_collide(target - position)

func _draw():
	draw_rect(Rect2(-width * 0.5, -height * 0.5, width, height), color)
	draw_rect(Rect2(-width * 0.5, -height * 0.5, width, 5.0), color.lightened(0.4))
	# Fleches pour indiquer le mouvement
	var arrow_color := color.lightened(0.6)
	if vertical:
		draw_line(Vector2(0, -height * 0.5 - 8), Vector2(0, -height * 0.5 - 18), arrow_color, 2.0)
		draw_line(Vector2(0, height * 0.5 + 8),  Vector2(0, height * 0.5 + 18),  arrow_color, 2.0)
	else:
		draw_line(Vector2(-width * 0.5 - 10, 0), Vector2(-width * 0.5 - 20, 0), arrow_color, 2.0)
		draw_line(Vector2(width * 0.5 + 10, 0),  Vector2(width * 0.5 + 20, 0),  arrow_color, 2.0)
