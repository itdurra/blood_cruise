class_name UIDialogue extends Control

@export var choice_button_scene: PackedScene
@export var player_name: String = "Brad"
@export var text_speed: int = 1

@onready var name_label: Label = %name_label
@onready var dialogue_label: Label = %dialogue_label
@onready var player_dialogue_label: Label = %player_dialogue_label
@onready var voice_line_player: AudioStreamPlayer = %voice_line_player
@onready var dialogue_box: PanelContainer = %dialogue_box
@onready var choice_container: HBoxContainer = %choice_container

signal dialogue_ended
signal animation_requested(anim_name_local: String)

var dialogue_res: DialogueResource
var is_typing: bool = false
var player_is_typing: bool = false
var total_characters: int = 0
var player_total_characters: int = 0
var disable_input: bool = false
var player_data: PlayerData

#build any services or other variables that we need in this context
func build() -> void:
	pass

# pass in and bind any dependencies that this context needs from parent
func bind_dependencies(
	dialogue_res_local: DialogueResource,
	player_data_local: PlayerData
) -> void:
	dialogue_res = dialogue_res_local
	player_data = player_data_local

# at this point, we have all dependencies resolved, and so we can do any
# setup that requires those, e.g. connect signals and use factories etc.
func setup() -> void:
	#if !dialogue_box.is_connected("gui_input", _handle_input):
	#	dialogue_box.connect("gui_input", _handle_input)

	if !self.is_connected("gui_input", _handle_input):
		self.connect("gui_input", _handle_input)

	#dialogue_res.connect("dialogue_ended", _check_populate_decision)
	dialogue_res.start_dialogue()
	self._call_dialogue_methods()
	self.grab_focus()

func next_line() -> void:
	if dialogue_res.has_next_line():
		dialogue_res.next_line()
		self._call_dialogue_methods()
	else:
		dialogue_res.end_dialogue()
		_check_populate_decision()

func _call_dialogue_methods() -> void:
	self.set_label()
	self.set_dialogue()
	self.set_voice_line()
	self.trigger_anim()

func set_label() -> void:
	if !dialogue_res:
		return

	name_label.text = dialogue_res.get_character_name()

#requests a dialogue
func set_dialogue() -> void:
	if !dialogue_res:
		return

	if name_label.text == player_name:
		player_dialogue_label.text = dialogue_res.get_text()

		#typewriter effect
		player_total_characters = player_dialogue_label.text.length()
		player_is_typing = true
		player_dialogue_label.visible_characters = 0
		dialogue_label.visible_characters = 0	

	else:
		dialogue_label.text = dialogue_res.get_text()

		#typewriter effect
		total_characters = dialogue_label.text.length()
		is_typing = true
		dialogue_label.visible_characters = 0
		player_dialogue_label.visible_characters = 0

#requests a voice line
func set_voice_line() -> void:
	if !dialogue_res:
		return

	voice_line_player.stream = dialogue_res.get_voice()
	voice_line_player.play()

#requests an animation
#no action if animation string is empty
func trigger_anim() -> void:
	if !dialogue_res:
		return

	var anim_name_local: String = dialogue_res.get_anim_name()
	var face_anim_name_local: String = dialogue_res.get_face_anim_name()

	if !anim_name_local.is_empty():
		emit_signal("animation_requested", anim_name_local)

	if !face_anim_name_local.is_empty():
		emit_signal("animation_requested", face_anim_name_local)

func _handle_input(event: InputEvent) -> void:
	if disable_input:
		return

	if (
		event.is_action_pressed("Interact") || 
		event.is_action_pressed("ui_accept")
	):
		self.next_line()

#typewriter effect
func _process(_delta: float) -> void:
	if name_label.text == player_name:
		if !player_is_typing:
			return

		if player_dialogue_label.visible_characters < player_total_characters:
			player_dialogue_label.visible_characters += text_speed	
		else:
			player_is_typing = false
	else:
		if !is_typing:
			return

		if dialogue_label.visible_characters < total_characters:
			dialogue_label.visible_characters += text_speed	
		else:
			is_typing = false

func _check_populate_decision() -> void:
	if !dialogue_res.has_decision(): #no decision so cleanup/end
		emit_signal("dialogue_ended")

		#pattern to delete nodes
		var nodes_to_delete_local: Array[Node]
		for decision_node_local in choice_container.get_children():
			nodes_to_delete_local.append(decision_node_local)
		while !nodes_to_delete_local.is_empty():
			var node_local: Node = nodes_to_delete_local.pop_back()
			node_local.queue_free()
		return

	var decision_dict_local: Dictionary = dialogue_res.get_decision()

	show_choice_text(true)

	for decision_local in decision_dict_local:
		#instantiate scene
		var decision_scene_local: UIDecisionButton = choice_button_scene.instantiate()
		choice_container.add_child(decision_scene_local)
		#setup decision scenes
		decision_scene_local.connect("choice_selected", _choice_selected)
		decision_scene_local.build()
		decision_scene_local.bind_dependencies(player_data)
		decision_scene_local.setup()
		#update decision choices ui
		decision_scene_local.set_button_text(decision_local)
		decision_scene_local.set_dialogue_resource(decision_dict_local[decision_local])


func _choice_selected(dialogue_res_local: DialogueResource) -> void:
	show_choice_text(false) #update ui

	dialogue_res = dialogue_res_local #update resource
	call_deferred("_choice_selected_deferred")

#for call deferred call
func _choice_selected_deferred() -> void:

	#start new dialogue
	#dialogue_res.connect("dialogue_ended", _check_populate_decision)
	dialogue_res.start_dialogue()
	self._call_dialogue_methods()
	self.grab_focus()

#helper to hide and show ui elements
func show_choice_text(show_choice_local: bool = true) -> void:
	if show_choice_local:
		#hide/show ui
		dialogue_label.hide()
		player_dialogue_label.hide()
		choice_container.show()
		#deal with focus
		self.mouse_filter = Control.MOUSE_FILTER_PASS
		#self.focus_mode = Control.FOCUS_NONE
		#disable gui_input
		disable_input = true
		#show mouse
		Input.mouse_mode = Input.MOUSE_MODE_VISIBLE
	else:
		#hide/show ui
		dialogue_label.show()
		player_dialogue_label.show()
		choice_container.hide()
		#deal with focus
		self.mouse_filter = Control.MOUSE_FILTER_STOP
		#self.focus_mode = Control.FOCUS_NONE
		#disable gui+input
		disable_input = false
		#hide mosue
		Input.mouse_mode = Input.MOUSE_MODE_CAPTURED
