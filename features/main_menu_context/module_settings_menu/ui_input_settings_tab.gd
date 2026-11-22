class_name UIInputSettingsTab extends VBoxContainer

var player_data: PlayerData

@export var input_remap_buttons: Array[InputReMapButton]

#build any services or other variables that we need in this context
func build() -> void:
	pass

func bind_dependencies(player_data_local: PlayerData) -> void:
	player_data = player_data_local
	
func setup() -> void:
	for button in input_remap_buttons:
		#prevent bug where would trigger before buttons
		#were ready
		#if button == null: 
		#	return
		button.build()
		button.bind_dependencies(player_data)
		button.setup()
