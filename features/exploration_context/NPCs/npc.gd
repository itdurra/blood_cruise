class_name NPC extends Node3D

#npc script to play an anim
#assumes an animation player is in the scene

#TODO: add support for anim trees, not just animationplayer.

@export var optional_starter_anim: String = ""
@export var optional_idle_anim: String = ""

@onready var anim_player: AnimationPlayer = %AnimationPlayer
@onready var face_anim_player: AnimationPlayer = %face_anim_player

var is_active: bool = false

signal npc_activated

func build() -> void:
	pass

func bind_dependencies() -> void:
	pass

func setup() -> void:
	if optional_starter_anim != "":
		play_anim(optional_starter_anim, true)

	anim_player.connect("animation_finished", _animation_finished)

#when anim is finished go to default idle anim
func _animation_finished(_anim_name_local: String ) -> void:
	if optional_idle_anim == "":
		return

	self.play_anim(optional_idle_anim)

#for enabling animations of NPC
func set_active() -> void:
	is_active = true
	emit_signal("npc_activated")

#for disabling animations of NPC
func set_inactive() -> void:
	is_active = false
	if optional_idle_anim != "":
		play_anim(optional_idle_anim)

func get_active() -> bool:
	return is_active

#anim player for body movements of NPC
func play_anim(
	anim_name: String, 
	ignore_active_local: bool = false
) -> void:
	
	if !ignore_active_local:
		if !is_active:
			return

	if anim_player && anim_player.has_animation(anim_name):
		anim_player.play(anim_name)

#anim player just for different faces
func play_face_anim(
	anim_name: String, 
	ignore_active_local: bool = false
) -> void:

	if !ignore_active_local:
		if !is_active:
			return

	if face_anim_player && face_anim_player.has_animation(anim_name):
		face_anim_player.play(anim_name)