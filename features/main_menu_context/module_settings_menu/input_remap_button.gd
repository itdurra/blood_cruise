class_name InputReMapButton extends Button

const CONTROLLER_LABELS: Dictionary = {
	JoyButton.JOY_BUTTON_A: "A",
	JoyButton.JOY_BUTTON_B: "B",
	JoyButton.JOY_BUTTON_X: "X",
	JoyButton.JOY_BUTTON_Y: "Y",
	JoyButton.JOY_BUTTON_LEFT_SHOULDER: "LB",
	JoyButton.JOY_BUTTON_RIGHT_SHOULDER: "RB",
	JoyButton.JOY_BUTTON_LEFT_STICK: "L3",
	JoyButton.JOY_BUTTON_RIGHT_STICK: "R3",
	JoyButton.JOY_BUTTON_DPAD_UP: "↑",
	JoyButton.JOY_BUTTON_DPAD_DOWN: "↓",
	JoyButton.JOY_BUTTON_DPAD_LEFT: "←",
	JoyButton.JOY_BUTTON_DPAD_RIGHT: "→",
	JoyButton.JOY_BUTTON_START: "Start",
	JoyButton.JOY_BUTTON_GUIDE: "Select",
}

const MOUSE_LABELS: Dictionary = {
	MOUSE_BUTTON_LEFT: "LMB",
	MOUSE_BUTTON_RIGHT: "RMB"
}

@export var action: String
@export var action_event_index: int = 0

var player_data: PlayerData 
var toggle_on: bool = true

#build any services or other variables that we need in this context
func build() -> void:
	toggle_mode = true

func bind_dependencies(player_data_local: PlayerData) -> void:
	player_data = player_data_local
	
func setup() -> void:
	pass
	#TODO: add save/load functionality 

	#_toggled(false)

func _ready() -> void:
	_toggled(false)

func _toggled(toggle_on_local: bool) -> void:
	if !action || !InputMap.has_action(action):
		return

	if toggle_on_local:
		text = "Awaiting Input!"
		return

	if action_event_index >= InputMap.action_get_events(action).size():
		text = "Unassigned!"
		return

	var input = InputMap.action_get_events(action)[action_event_index]
	if input is InputEventJoypadButton:
		if CONTROLLER_LABELS.has(input.button_index):
			text = CONTROLLER_LABELS.get(input.button_index)
		else:
			text = "Button " + str(input.button_index)
	
	if input is InputEventKey:
		if input.physical_keycode != 0:
			text = OS.get_keycode_string(input.physical_keycode)
		else:
			text = OS.get_keycode_string(input.keycode)
	
	if input is InputEventMouseButton:
		if MOUSE_LABELS.has(input.button_index):
			text = MOUSE_LABELS.get(input.button_index)
		else:
			text = "MB" + str(input.button_index)


func _input(event: InputEvent) -> void:
	if !InputMap.has_action(action):
		return

	if !is_pressed():
		return

	if(
		event.is_pressed() && 
		(
			event is InputEventKey || 
			event is InputEventJoypadButton ||
			event is InputEventMouseButton
		)
	):
		var action_events_list: Array[InputEvent] = InputMap.action_get_events(action)
		if action_event_index < action_events_list.size():
			InputMap.action_erase_event(
				action, action_events_list[action_event_index]
			)
		
		InputMap.action_add_event(action, event)
		action_event_index = InputMap.action_get_events(action).size() - 1
		button_pressed = false
		release_focus()

#for cancelling an input
#removing this because it stops assigning mouse buttons
#func _input(event: InputEvent) -> void:
#	if event is InputEventMouseButton && event.is_pressed():
#		button_pressed = false
#		release_focus()
