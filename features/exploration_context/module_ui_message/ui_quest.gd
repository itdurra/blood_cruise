extends UIMessage

#update quest UI

@export var scale_target: float = .1

var t: Tween
var scale_start: Vector2

#keep this in ready because otherwise reads as 0,0
#when using build
func _ready() -> void:
	scale_start = description.offset_transform_scale

func update_ui(text_local: String) -> void:
	super.update_ui(text_local)

	if t:
		t.kill()

	var target_vec_local: Vector2 = Vector2(
		(scale_start.x + scale_target),
		(scale_start.y + scale_target)
	)
	
	t = create_tween()
	t.set_trans(Tween.TRANS_BOUNCE)
	t.set_ease(Tween.EASE_IN)
	t.set_parallel(false)
	t.tween_property(description, "offset_transform_scale", target_vec_local, 1.0)
	t.tween_property(description, "offset_transform_scale", scale_start, 1.0)
