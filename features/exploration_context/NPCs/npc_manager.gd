class_name NPCManager extends Node

@export var npcs: Array[NPC]

func build() -> void:
	pass

func bind_dependencies() -> void:
	pass

func setup() -> void:
	self._mount_npcs()

func _mount_npcs() -> void:
	for npc in npcs:
		npc.build()
		npc.bind_dependencies()
		npc.setup()
		npc.connect("npc_activated", _handle_npc)

func _handle_npc() -> void:
	pass

#play animation for active ncp's
func play_anim(anim_name: String) -> void:
	for npc in npcs:
		if npc.get_active():
			npc.play_anim(anim_name)
			npc.play_face_anim(anim_name)
