class_name IntroGeeseBumps
extends CanvasLayer
## Reusable GeeseBumps splash sequence: Black -> White -> Logo -> White -> Black -> Game.

signal finished

var _bg: ColorRect
var _logo: TextureRect


func _ready() -> void:
	layer = 100
	var vp := get_viewport().get_visible_rect().size
	_bg = ColorRect.new()
	_bg.color = Color(0.0, 0.0, 0.0, 1.0)
	_bg.size = vp
	_bg.mouse_filter = Control.MOUSE_FILTER_STOP
	add_child(_bg)

	_logo = TextureRect.new()
	_logo.texture = load("res://assets/marca/geesebumps_logo.png")
	_logo.expand_mode = TextureRect.EXPAND_IGNORE_SIZE
	_logo.stretch_mode = TextureRect.STRETCH_KEEP_ASPECT_CENTERED
	var lw := vp.x * 0.64
	var lh := lw * (9.0 / 16.0)
	_logo.size = Vector2(lw, lh)
	_logo.position = Vector2((vp.x - lw) * 0.5, (vp.y - lh) * 0.5)
	_logo.pivot_offset = _logo.size * 0.5
	_logo.modulate.a = 0.0
	_logo.mouse_filter = Control.MOUSE_FILTER_IGNORE
	add_child(_logo)


func show_logo_static() -> void:
	_bg.color = Color(1.0, 1.0, 1.0, 1.0)
	_logo.modulate.a = 1.0
	_logo.scale = Vector2.ONE


func play() -> void:
	_bg.color = Color(0.0, 0.0, 0.0, 1.0)
	_logo.modulate.a = 0.0
	_logo.scale = Vector2(0.95, 0.95)
	var tw := create_tween()
	tw.tween_property(_bg, "color", Color(1.0, 1.0, 1.0, 1.0), 0.55).set_trans(Tween.TRANS_SINE)
	tw.tween_property(_logo, "modulate:a", 1.0, 0.45).set_trans(Tween.TRANS_QUAD).set_ease(Tween.EASE_OUT)
	tw.parallel().tween_property(_logo, "scale", Vector2.ONE, 0.45).set_trans(Tween.TRANS_QUAD).set_ease(Tween.EASE_OUT)
	tw.tween_interval(1.20)
	tw.tween_property(_logo, "modulate:a", 0.0, 0.45).set_trans(Tween.TRANS_QUAD).set_ease(Tween.EASE_IN)
	tw.tween_property(_bg, "color", Color(0.0, 0.0, 0.0, 1.0), 0.50).set_trans(Tween.TRANS_SINE)
	tw.tween_property(_bg, "modulate:a", 0.0, 0.40).set_trans(Tween.TRANS_QUAD).set_ease(Tween.EASE_OUT)
	tw.tween_callback(func():
		finished.emit()
		queue_free()
	)
