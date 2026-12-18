class_name CaptainIntercomContext extends Node

@onready var anim_player: AnimationPlayer = %anim_player
@onready var cutscene_audio: AudioStreamPlayer = %cutscene_audio
@onready var npc: NPC = %captain_cruz
@onready var ui_dialogue: UIDialogue = %ui_dialogue
@onready var camera: Camera3D = %camera

@export var captain_intro_dialogue: DialogueResource
@export var start_anim_name: String = "camera_zoom"
@export var end_anim_name: String = "fade_out"

signal scene_finished

var player_data: PlayerData

#build any services or other variables that we need in this context
func build() -> void:
	pass

# pass in and bind any dependencies that this context needs from parent
func bind_dependencies(_player_data_local: PlayerData) -> void:
	player_data = _player_data_local

# at this point, we have all dependencies resolved, and so we can do any
# setup that requires those, e.g. connect signals and use factories etc.
func setup() -> void:
	anim_player.connect("animation_finished", _animation_finished)
	self.mount_npc()
	self.play_anim(start_anim_name)
	cutscene_audio.play()

	#camera settings
	update_camera_fov()
	player_data.connect("player_data_changed", update_camera_fov)

	#hide mouse
	Input.mouse_mode = Input.MOUSE_MODE_HIDDEN

func mount_npc() -> void:
	npc.build()
	npc.bind_dependencies()
	npc.setup()
	#special methods for Captain cruz
	npc.hide_weights()
	npc.hide_sword()

func mount_ui_dialogue() -> void:
	ui_dialogue.build()
	ui_dialogue.bind_dependencies(captain_intro_dialogue, player_data)
	ui_dialogue.setup()
	ui_dialogue.connect("dialogue_ended", _end_dialogue)
	ui_dialogue.show()

func _animation_finished(anim_name_local: String):
	if anim_name_local == start_anim_name:
		self.mount_ui_dialogue()

func _end_dialogue() -> void:
	ui_dialogue.queue_free()
	play_anim(end_anim_name)

#called by anim player
func emit_scene_finished() -> void:
	scene_finished.emit()

#play default animation
func play_anim(anim_name_local: String) -> void:
	if anim_player && anim_player.has_animation(anim_name_local):
		anim_player.play(anim_name_local)

func update_camera_fov() -> void:
	camera.fov = player_data.get_camera_fov()
