class_name PlayerData extends Resource

#game data
@export var perfect_survey_fish_guy: bool = false
@export var perfect_survey_wino_mom: bool = false
@export var perfect_survey_frat_guy: bool = false

#display_settings
@export var display: int = 0
@export var resolution: float = 1.0 #100% of detected resolution
@export var fullscreen: int = 3 #fullscreen
@export var vsync: int = 0 #disabled
#game_settings
@export var camera_fov: float = 75
@export var mouse_sens: float = .25
@export var vertex_wobble: float = .84
#audio_settings
@export var master_volume_slider: float = -20
@export var music_volume_slider: float = -20
@export var sfx_volume_slider: float = -20
@export var ambient_volume_slider: float = -20
@export var voice_volume_slider: float = -20

#DEFAULTS for RESETTING
#display_settings
const display_default: int = 0
const resolution_default: float = 1.0 #100% of detected resolution
const fullscreen_default: int = 3 #fullscreen
const vsync_default: int = 0 #disabled
#game_settings
const camera_fov_default: float = 75
const mouse_sens_default: float = .25
const vertex_wobble_default: float = .86
#audio_settings
const master_volume_slider_default: float = -20
const music_volume_slider_default: float = -20
const sfx_volume_slider_default: float = -20
const ambient_volume_slider_default: float = -20
const voice_volume_slider_default: float = -20

signal player_data_changed

#getter/setters

func get_perfect_survey_fish_guy() -> bool:
	return perfect_survey_fish_guy

func set_perfect_survey_fish_guy(value_local: bool) -> void:
	perfect_survey_fish_guy = value_local

func get_perfect_survey_wino_mom() -> bool:
	return perfect_survey_wino_mom

func set_perfect_survey_wino_mom(value_local: bool) -> void:
	perfect_survey_wino_mom = value_local

func get_perfect_survey_frat_guy() -> bool:
	return perfect_survey_frat_guy

func set_perfect_survey_frat_guy(value_local: bool) -> void:
	perfect_survey_frat_guy = value_local

#convienience method for all surveys perfect
func get_perfect_surveys() -> bool:
	return (
		perfect_survey_fish_guy 
		&& perfect_survey_wino_mom 
		&& perfect_survey_fish_guy
	)

func get_display() -> int:
	return display

func set_display(value_local: int) -> void:
	display = value_local

func get_resolution() -> float:
	return resolution

func set_resolution(value_local: float) -> void:
	resolution = value_local

func get_fullscreen() -> int:
	return fullscreen

func set_fullscreen(value_local: int) -> void:
	fullscreen = value_local

func get_vsync() -> int:
	return vsync

func set_vsync(value_local: int) -> void:
	vsync = value_local

func get_vertex_wobble() -> float:
	return vertex_wobble

func set_vertex_wobble(value_local: float) -> void:
	vertex_wobble = value_local
	emit_signal("player_data_changed")

func get_camera_fov() -> float:
	return camera_fov

func set_camera_fov(value_local: float) -> void:
	camera_fov = value_local
	emit_signal("player_data_changed")

func get_mouse_sens() -> float:
	return mouse_sens

func set_mouse_sens(value_local: float) -> void:
	mouse_sens = value_local
	emit_signal("player_data_changed")

func get_master_volume_slider() -> float:
	return master_volume_slider

func set_master_volume_slider(value_local: float) -> void:
	master_volume_slider = value_local

func get_music_volume_slider() -> float:
	return music_volume_slider

func set_music_volume_slider(value_local: float) -> void:
	music_volume_slider = value_local

func get_sfx_volume_slider() -> float:
	return sfx_volume_slider

func set_sfx_volume_slider(value_local: float) -> void:
	sfx_volume_slider = value_local

func get_ambient_volume_slider() -> float:
	return ambient_volume_slider

func set_ambient_volume_slider(value_local: float) -> void:
	ambient_volume_slider = value_local

func get_voice_volume_slider() -> float:
	return voice_volume_slider

func set_voice_volume_slider(value_local: float) -> void:
	voice_volume_slider = value_local


#resetters
func reset_display() -> void:
	display = display_default

func reset_resolution() -> void:
	resolution = resolution_default

func reset_fullscreen() -> void:
	fullscreen = fullscreen_default

func reset_vsync() -> void:
	vsync = vsync_default

func reset_vertex_wobble() -> void:
	vertex_wobble = vertex_wobble_default
	emit_signal("player_data_changed")

func reset_camera_fov() -> void:
	camera_fov = camera_fov_default

func reset_mouse_sens() -> void:
	mouse_sens = mouse_sens_default
	emit_signal("player_data_changed")

func reset_master_volume_slider() -> void:
	master_volume_slider = master_volume_slider_default

func reset_music_volume_slider() -> void:
	music_volume_slider = music_volume_slider_default

func reset_sfx_volume_slider() -> void:
	sfx_volume_slider = sfx_volume_slider_default

func reset_ambient_volume_slider() -> void:
	ambient_volume_slider = ambient_volume_slider_default

func reset_voice_volume_slider() -> void:
	voice_volume_slider = voice_volume_slider_default
