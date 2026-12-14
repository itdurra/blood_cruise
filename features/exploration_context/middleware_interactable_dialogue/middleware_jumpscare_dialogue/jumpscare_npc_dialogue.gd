extends Interactable

@export var dialogue_res: DialogueResource
@export var npc: NPC #npc to activate for dialogue

@onready var marker: DragCharacterTo3DMarker = %marker
@onready var audio: AudioStreamPlayer = %audio

func _setup_continued() -> void:
	marker.build()
	marker.bind_dependencies(player)
	marker.setup()

func trigger_effect() -> void:
	npc.set_active()

func _ready() -> void:
	dialogue_res.connect("dialogue_ended", _dialogue_ended)

#no input
func _handle_input(_event: InputEvent) -> void:
	pass

func _handle_area_entered(_area: Area3D) -> void:
	area_trigger.disconnect("area_entered", _handle_area_entered)
	area_trigger.disconnect("area_exited", _handle_area_exited)
	emit_signal("interaction_triggered")
	self._start_dialogue()

#emit start dialogue signal if it exists
func _start_dialogue() -> void:
	if dialogue_res == null:
		return

	marker.drag_character()
	audio.play()
	
	if npc != null:
		npc.set_active()

	emit_signal("dialogue_requested", dialogue_res)

func _dialogue_ended() -> void:
	if npc != null:
		npc.set_inactive()