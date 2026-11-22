class_name Throwable extends Interactable

@onready var ui_throwable: Control = %ui_throwable
@onready var rigid_body: RigidBody3D = %rigid_body
@onready var rigid_body_col: CollisionShape3D = %rigid_body_col

var is_holding: bool = false

#override this method to handle input during a collision
func _handle_input(event: InputEvent) -> void:
	if event.is_action_pressed("Interact"):
		if is_holding:
			_throw_throwable()
		else:
			area_trigger.disconnect("area_entered", _handle_area_entered)
			area_trigger.disconnect("area_exited", _handle_area_exited)
			emit_signal("interaction_triggered")
			_pickup_throwable()

func _pickup_throwable() -> void:
	#rigid_body.sleeping = true
	#rigid_body_col.disabled = true
	rigid_body.freeze = true

	is_holding = true
	ui_interactable.hide()
	ui_throwable.show()
	var player_throwable: Node3D = player.get_object_location()
	self._move_node(rigid_body, player_throwable)

func _throw_throwable() -> void:
	print("throw")

	#rigid_body.sleeping = false
	is_holding = false
	rigid_body.top_level = true
	rigid_body.freeze = false
	rigid_body.apply_central_impulse(
		-player.get_player_camera().global_transform.basis.z * 20.0
	)
	ui_throwable.hide()

#override this method to continue setup
func _setup_continued() -> void:
	self.enable_interaction()
	rigid_body.sleeping = false
	ui_throwable.connect("gui_input", _handle_input)
	ui_throwable.hide()

#for when an effect is needed after setup
func trigger_effect() -> void:
	pass

func _move_node(node: Node3D, new_parent: Node3D): # node - the node that you want to move, new_parent - where you want to move the node
	node.get_parent().remove_child(node) # Get node's parent and remove node from it    
	new_parent.add_child(node) # Add node to new parent as a child  
	node.position = Vector3(0,0,0)
	node.rotation = Vector3(0,0,0)
