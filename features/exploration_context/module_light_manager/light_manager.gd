class_name LightManager extends Node3D

@export var light_parent_node: Node3D

var lights: Array[Light3D]

#build any services or other variables that we need in this context
func build() -> void:
	#given a parent node add all lights contained within
	#to an array for later managing
	if light_parent_node:
		self.add_lights(light_parent_node)
	else:
		self.add_lights(self)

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

func add_lights(node_local: Node3D) -> void:
	for node in self._get_all_children(node_local):
		if node is OmniLight3D || node is SpotLight3D:
			lights.append(node)	

#get all child nodes recursively
func _get_all_children(node: Node) -> Array[Node]:
	var nodes: Array[Node] = []
	for N in node.get_children():
		if N.get_child_count() > 0:
			nodes.append(N)
			nodes.append_array(_get_all_children(N))
		else:
			nodes.append(N)
	return nodes