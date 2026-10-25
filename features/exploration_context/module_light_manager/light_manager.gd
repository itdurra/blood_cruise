class_name LightManager extends Node3D

@export var lights: Array[Light3D]

#build any services or other variables that we need in this context
func build() -> void:
	pass

# pass in and bind any dependencies that this context needs from parent
func bind_dependencies() -> void:
	pass

# at this point, we have all dependencies resolved, and so we can do any
# setup that requires those, e.g. connect signals and use factories etc.
func setup() -> void:
	pass

func hide_lights() -> void:
	self.hide()

func show_lights() -> void:
	self.show()
