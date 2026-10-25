class_name QuestManager extends Node

@export var quests: Array[Quest]

var player: PlayerCharacter
var ui_quest: UIMessage
var light_manager: LightManager

#build any services or other variables that we need in this context
func build() -> void:
	pass

# pass in and bind any dependencies that this context needs from parent
func bind_dependencies(
	player_local: PlayerCharacter,
	ui_quest_local: UIMessage,
	light_manager_local: LightManager
) -> void:
	player = player_local
	ui_quest = ui_quest_local
	light_manager = light_manager_local

# at this point, we have all dependencies resolved, and so we can do any
# setup that requires those, e.g. connect signals and use factories etc.
func setup() -> void:
	pass

func get_quests() -> Array[Quest]:
	return quests

func mount_quests() -> void:
	for quest in quests:
		quest.build()
		quest.bind_dependencies(
			player,
			light_manager
		)
		quest.setup()

func _setup_first_quest() -> void:
	if quests.size() == 0:
		return

	quests[0].enable_interaction()
	quests[0].start_quest()
	quests[0].connect("quest_ended", _update_quests)

	var name_local = quests[0].get_quest_description()
	ui_quest.update_ui(name_local)

#end last active quest and start next quest
func _update_quests() -> void:
	var next_quest_gate: bool = false 

	for quest in quests:
		if next_quest_gate:
			quest.enable_interaction()
			break

		if quest.is_active_quest():
			quest.end_quest()
			quest.disable_interaction()
			next_quest_gate = true