extends Interactable

#data resources
@export var dialogue_res: DialogueResource

@onready var outline: MeshInstance3D = %outline
@onready var marker: DragCharacterTo3DMarker = %marker

func _setup_continued() -> void:
	outline.hide()

	marker.build()
	marker.bind_dependencies(player)
	marker.setup()

func _ready() -> void:
	dialogue_res.connect("dialogue_ended", _dialogue_ended)

#NOTE: overriding and disabling this because now it autotriggers
func _handle_input(_event: InputEvent) -> void:
	pass

#handle input during a collision
func _handle_area_entered(_area: Area3D) -> void:
	area_trigger.disconnect("area_entered", _handle_area_entered)
	area_trigger.disconnect("area_exited", _handle_area_exited)
	emit_signal("interaction_triggered")
	ui_interactable.hide()
	outline.hide()
	self._start_dialogue()
		
#func _handle_area_entered(_area: Area3D) -> void:
#	ui_interactable.show()
#	outline.show()

func _handle_area_exited(_area: Area3D) -> void:
	ui_interactable.hide()
	outline.hide()

#emit start dialogue signal if it exists
func _start_dialogue() -> void:
	if dialogue_res == null:
		return

	marker.drag_character()
	emit_signal("dialogue_requested", dialogue_res)

func _dialogue_ended() -> void:
	pass

func enable_interaction() -> void:
	super.enable_interaction()
	self.show()

func disable_interaction() -> void:
	super.disable_interaction()
	self.hide()