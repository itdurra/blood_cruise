class_name Door extends Node

@onready var anim_player: AnimationPlayer = %anim_player

func play_anim(anim_name_local: String) -> void:
	if anim_player && anim_player.has_animation(anim_name_local):
		anim_player.play(anim_name_local)