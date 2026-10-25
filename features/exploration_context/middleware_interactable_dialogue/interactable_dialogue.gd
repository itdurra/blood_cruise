extends Interactable 

#data resources
@export var dialogue_res: DialogueResource

#node
@onready var marker: DragCharacterTo3DMarker = %marker

func _setup_continued() -> void:
	marker.build()
	marker.bind_dependencies(player)
	marker.setup()

#handle input during a collision
func _handle_input(event: InputEvent) -> void:
	print("inputty")

	if event.is_action_pressed("Interact"):
		area_trigger.disconnect("area_entered", _handle_area_entered)
		area_trigger.disconnect("area_exited", _handle_area_exited)
		emit_signal("interaction_triggered")
		ui_interactable.hide()
		self._start_dialogue()

#emit start dialogue signal if it exists
func _start_dialogue() -> void:
	if dialogue_res == null:
		return

	marker.drag_character()

	emit_signal("dialogue_requested", dialogue_res)
