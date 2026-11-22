class_name ExteriorSSBlissContext extends Node

@onready var anim_player: AnimationPlayer = %anim_player
@onready var continue_button: Button = %continue_button                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                 
@onready var cutscene_audio: AudioStreamPlayer = %cutscene_audio

@export var anim_name: String = "show_text"

signal scene_finished

#build any services or other variables that we need in this context
func build() -> void:
	pass

# pass in and bind any dependencies that this context needs from parent
func bind_dependencies(_player_data_local: PlayerData) -> void:
	pass

# at this point, we have all dependencies resolved, and so we can do any
# setup that requires those, e.g. connect signals and use factories etc.
func setup() -> void:
	self.play_anim()
	cutscene_audio.play()
	continue_button.connect("pressed", scene_finished.emit)

#triggered by anim player
func emit_scene_finished() -> void:
	scene_finished.emit()

#play default animation
func play_anim() -> void:
	if anim_player && anim_player.has_animation(anim_name):
		anim_player.play(anim_name)
