class_name RecordDecision extends Node

@export var fish_guy_choice1: DialogueResource
@export var fish_guy_choice2: DialogueResource
@export var wino_mom_choice1: DialogueResource
@export var wino_mom_choice2: DialogueResource
@export var frat_guy_choice1: DialogueResource
@export var frat_guy_choice2: DialogueResource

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
	pass

#---------------validation for decisions--------------------#

func check_decision(dialogue_res_local: DialogueResource) -> void:
	
	match dialogue_res_local:
		fish_guy_choice1:
			player_data.set_perfect_survey_fish_guy(true)
		fish_guy_choice2:
			player_data.set_perfect_survey_fish_guy(false)
		wino_mom_choice1:
			player_data.set_perfect_survey_wino_mom(true)
		wino_mom_choice2:
			player_data.set_perfect_survey_wino_mom(false)
		frat_guy_choice1:
			player_data.set_perfect_survey_frat_guy(true)
		frat_guy_choice2:
			player_data.set_perfect_survey_frat_guy(false)
