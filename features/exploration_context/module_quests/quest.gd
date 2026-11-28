class_name Quest extends Node

@export var quest_res: QuestResource
@export var interaction: Interactable

#downstream we need these for different types of interactions
var player: PlayerCharacter
var light_manager: LightManager

signal quest_objective_reached

#build any services or other variables that we need in this context
func build() -> void:
	pass

# pass in and bind any dependencies that this context needs from parent
func bind_dependencies(
	player_local: PlayerCharacter,
	light_manager_local: LightManager
) -> void:
	player = player_local
	light_manager = light_manager_local

# at this point, we have all dependencies resolved, and so we can do any
# setup that requires those, e.g. connect signals and use factories etc.
func setup() -> void:
	self._mount_interactable()

func _mount_interactable() -> void:
	interaction.build()
	interaction.bind_dependencies(player, light_manager)
	interaction.setup()
	
	interaction.connect(
		"interaction_triggered", self._quest_objective_reached
	)

#return if quest res is in progress status
func is_active_quest() -> bool:
	return quest_res.is_active_quest()

#start quest and emit signal if it exists
func start_quest() -> void:
	if quest_res == null:
		return

	quest_res.start_quest()
	interaction.trigger_effect() #usually nothing, but needed for circuit box
	#emit_signal("quest_started", quest_res.get_quest_description())

func get_quest_description() -> String:
	if quest_res == null:
		return ""

	return quest_res.get_quest_description()

#we want a quest manager to handle this so just
#send a signal
func _quest_objective_reached() -> void:
	emit_signal("quest_objective_reached")

#end quest and emit signal
func end_quest() -> void:
	if quest_res == null:
		return

	quest_res.end_quest()

func enable_interaction() -> void:
	if interaction == null:
		return

	interaction.enable_interaction()

func disable_interaction() -> void:
	if interaction == null:
		return

	interaction.disable_interaction()
