class_name CustomArrow extends Node

#handles updating custom mouse cursors
#enum documented here: https://docs.godotengine.org/en/stable/classes/class_input.html#enum-input-cursorshape

@export var arrow: CompressedTexture2D
@export var point: CompressedTexture2D

#build any services or other variables that we need in this context
func build() -> void:
	pass

# pass in and bind any dependencies that this context needs from parent
func bind_dependencies() -> void:
	pass

# at this point, we have all dependencies resolved, and so we can do any
# setup that requires those, e.g. connect signals and use factories etc.
func setup() -> void:
	if !arrow || !point:
		if OS.is_debug_build():
			push_error("vars not set")
		return

	Input.set_custom_mouse_cursor(arrow, Input.CURSOR_ARROW)
	Input.set_custom_mouse_cursor(point, Input.CURSOR_POINTING_HAND)