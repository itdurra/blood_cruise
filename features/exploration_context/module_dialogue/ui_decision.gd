class_name UIDecisionButton extends Button

@onready var record_decision: RecordDecision = %record_decision

signal choice_selected(dialogue_res_local: DialogueResource)

var dialogue_res: DialogueResource
var player_data: PlayerData

#build any services or other variables that we need in this context
func build() -> void:
	pass

# pass in and bind any dependencies that this context needs from parent
func bind_dependencies(player_data_local: PlayerData) -> void:
	player_data = player_data_local

# at this point, we have all dependencies resolved, and so we can do any
# setup that requires those, e.g. connect signals and use factories etc.
func setup() -> void:
	self.connect("pressed", _handle_press)
	
func _mount_record_choice() -> void:
	record_decision.build()
	record_decision.bind_dependencies(player_data)
	record_decision.setup()

func _handle_press() -> void:
	if dialogue_res == null:
		return

	record_decision.check_decision(dialogue_res)

	choice_selected.emit(dialogue_res)

func capture_focus() -> void:
	self.grab_focus()

func set_button_text(text_local: String) -> void:
	self.text = text_local

func set_dialogue_resource(dialogue_res_local: DialogueResource) -> void:
	dialogue_res = dialogue_res_local
