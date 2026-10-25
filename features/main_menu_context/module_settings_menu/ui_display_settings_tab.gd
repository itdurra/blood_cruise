class_name UIDisplaySettingsTab extends VBoxContainer

@onready var display_option: OptionButton = %display_option
@onready var resolution_slider: HSlider = %resolution_slider
@onready var fullscreen_option: OptionButton = %fullscreen_option
@onready var vsync_option: OptionButton = %vsync_option

var player_data: PlayerData

#build any services or other variables that we need in this context
func build() -> void:
	pass

func bind_dependencies(player_data_local: PlayerData) -> void:
	player_data = player_data_local
	
func setup() -> void:
	self.add_display_options()
	self.set_display_option(player_data.get_display())
	display_option.item_selected.connect(_handle_display_value_changed)

	self.set_resolution_value(player_data.get_resolution())
	resolution_slider.value_changed.connect(_handle_resolution_value_changed)

	self.set_fullscreen_option(player_data.get_fullscreen())
	fullscreen_option.item_selected.connect(_handle_fullscreen_value_changed)

	self.set_vsync_option(player_data.get_vsync())
	vsync_option.item_selected.connect(_handle_vsync_value_changed)

#populate options button
func add_display_options() -> void:
	var display_num: int = DisplayServer.get_screen_count()

	for i in display_num:
		display_option.add_item(str(i), i)

#init populate settings
func set_display_option(value_local: int) -> void:
	if value_local >= display_option.item_count:
		display_option.select(0) 
		DisplayServer.window_set_current_screen(0)
		return

	display_option.select(value_local)
	DisplayServer.window_set_current_screen(value_local)

func set_resolution_value(value_local: float) -> void:
	resolution_slider.value = value_local
	get_viewport().scaling_3d_scale = value_local

func set_fullscreen_option(value_local: int) -> void:
	fullscreen_option.select(value_local)
	DisplayServer.window_set_mode(value_local)

func set_vsync_option(value_local: int) -> void:
	vsync_option.select(value_local)
	DisplayServer.window_set_vsync_mode(value_local)

#event handlers
func _handle_display_value_changed(value_local: int) -> void:
	player_data.set_display(value_local)
	DisplayServer.window_set_current_screen(value_local)
	ProjectSettings.set("display/window/size/initial_screen", value_local)

func _handle_resolution_value_changed(value_local: float) -> void:
	player_data.set_resolution(value_local)
	get_viewport().scaling_3d_scale = value_local

func _handle_fullscreen_value_changed(value_local: int) -> void:
	player_data.set_fullscreen(value_local)
	DisplayServer.window_set_mode(value_local)

func _handle_vsync_value_changed(value_local: int) -> void:
	player_data.set_vsync(value_local)
	DisplayServer.window_set_vsync_mode(value_local)

#resetter
func reset() -> void:
	player_data.reset_display()
	self.add_display_options()
	self.set_display_option(player_data.get_display())
	display_option.item_selected.connect(_handle_display_value_changed)

	player_data.reset_resolution()
	self.set_resolution_value(player_data.get_resolution())
	resolution_slider.value_changed.connect(_handle_resolution_value_changed)

	player_data.reset_fullscreen()
	self.set_fullscreen_option(player_data.get_fullscreen())
	fullscreen_option.item_selected.connect(_handle_fullscreen_value_changed)

	player_data.reset_vsync()
	self.set_vsync_option(player_data.get_vsync())
	vsync_option.item_selected.connect(_handle_vsync_value_changed)
