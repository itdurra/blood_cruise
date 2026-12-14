class_name ExplorationContext extends Node

@onready var random_interactables: Node3D = %random_interactables
@onready var quest_manager: QuestManager = %quest_manager
@onready var npc_manager: NPCManager = %npc_manager
@onready var player: PlayerCharacter = %player
@onready var ui_dialogue: UIDialogue = %ui_dialogue
@onready var ui_quest: UIMessage = %ui_quest
@onready var anim_player: AnimationPlayer = %anim_player
@onready var audio_custom_player: AudioCustomPlayer = %audio_custom_player
@onready var light_manager: LightManager = %light_manager
@onready var final_standoff: FinalStandoff = %final_standoff

var player_data: PlayerData

#build any services or other variables that we need in this context
func build() -> void:
	pass

# pass in and bind any dependencies that this context needs from parent
func bind_dependencies(player_data_local: PlayerData) -> void:
	player_data = player_data_local

# at this point, we have all dependencies resolved, and so we can do any
# setup that requires those, e.g. connect signals and use factories etc.
func setup() -> void:
	#player character
	self._mount_player()

	#TODO: place this appropriately
	#self._mount_final_standoff()

	#handle dialogue ui
	ui_dialogue.connect("dialogue_ended", _hide_dialogue_module)
	ui_dialogue.connect("animation_requested", _play_anim)
	self._hide_dialogue_module(false)

	#audio player
	self._mount_audio()

	#handle quests and random interactions
	self._mount_quest_manager()
	self._mount_random_interactables()
	self._mount_npc_manager()

func _mount_final_standoff() -> void:
	final_standoff.build()
	final_standoff.bind_dependencies(player)
	final_standoff.setup()
	final_standoff.animation_manager.connect("dialogue_requested", _mount_dialogue_module)


	#TODO: remove this for testing
	final_standoff.trigger_final_standoff_cutscene()

#mount npc animation player/handler
func _mount_npc_manager() -> void:
	npc_manager.build()
	npc_manager.bind_dependencies()
	npc_manager.setup()

#mount quest manager, and downstream quests/interactions
func _mount_quest_manager() -> void:
	quest_manager.build()
	quest_manager.bind_dependencies(
		player,
		ui_quest,
		light_manager
	)
	quest_manager.setup()

	for quest in quest_manager.get_quests():
		if quest == null:
			continue

		quest.interaction.connect("dialogue_requested", _mount_dialogue_module)
		quest.interaction.connect("animation_requested", _play_anim)

#mount interactions not connected to any quest
func _mount_random_interactables() -> void:
	for interaction in random_interactables.get_children():
		interaction.connect("dialogue_requested", _mount_dialogue_module)
		interaction.connect("animation_requested", _play_anim)
		interaction.build()
		interaction.bind_dependencies(player, light_manager)
		interaction.setup()

func _mount_audio() -> void:
	audio_custom_player.build()
	audio_custom_player.bind_dependencies()
	audio_custom_player.setup()

#setup player module
func _mount_player() -> void:
	player.build()
	player.bind_dependencies(player_data)
	player.setup()

#--------------------- dialogue module -----------------------#

#do the work of mounting the context
func _mount_dialogue_module(dialogue_res_local: DialogueResource) -> void:
	self._show_dialogue_module()
	ui_dialogue.build()
	ui_dialogue.bind_dependencies(dialogue_res_local, player_data)
	ui_dialogue.setup()

func _hide_dialogue_module(enable_player: bool = true) -> void:
	audio_custom_player.update_music(false)
	ui_dialogue.hide()
	ui_quest.show()
	if enable_player:
		player.enable_player()

func _show_dialogue_module() -> void:
	audio_custom_player.update_music(true)
	ui_dialogue.show()
	ui_quest.hide()
	player.disable_player()

func _play_anim(anim_name_local: String) -> void:
	if anim_player && anim_player.has_animation(anim_name_local):
		anim_player.play(anim_name_local)

	#also pass animation to the NPC
	npc_manager.play_anim(anim_name_local)
