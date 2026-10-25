class_name UIGameSettingsTab extends VBoxContainer

#TODO: rewrite this to isntead update a playerdata resource that is passed around

#audio
@onready var fov_slider: HSlider = %fov_slider
@onready var mouse_sens_slider: HSlider = %mouse_sens_slider
@onready var vertex_wobble_slider: HSlider = %vertex_wobble_slider

var player_data: PlayerData

#build any services or other variables that we need in this context
func build() -> void:
	pass

func bind_dependencies(player_data_local: PlayerData) -> void:
	player_data = player_data_local
	
func setup() -> void:
	fov_slider.value = player_data.get_camera_fov()
	fov_slider.value_changed.connect(_handle_fov_value_changed)
	mouse_sens_slider.value = player_data.get_mouse_sens()
	mouse_sens_slider.value_changed.connect(_handle_mouse_sens_value_changed)
	vertex_wobble_slider.value = player_data.get_vertex_wobble()
	vertex_wobble_slider.value_changed.connect(_handle_vertex_wobble_value_changed)

func _handle_vertex_wobble_value_changed(value_local: float) -> void:
	player_data.set_vertex_wobble(value_local)

func _handle_mouse_sens_value_changed(value_local: float) -> void:
	player_data.set_mouse_sens(value_local)

func _handle_fov_value_changed(value_local: float) -> void:
	player_data.set_camera_fov(value_local)
