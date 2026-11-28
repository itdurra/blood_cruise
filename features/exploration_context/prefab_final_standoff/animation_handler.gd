class_name FinalStandoffAnimationHandler extends Node

@export var anim_tree: AnimationTree
@export var monster: NPC

#captain anim names
@export var stabbing_anim_name: String = "stabbing_001"
@export var idle_anim_name: String = "idle_001"
@export var threat_walk_anim_name: String = "threat_walk_001"
@export var sword_resting_anim_name: String = "sword_resting_001"
@export var sword_slash_anim_name: String = "slash_001"
#player anim names
@export var player_fall_over_anim_name: StringName = "fall_over"
@export var player_death_anim_name: String = "death_fade_to_black"
#captain anim_tree names
@export var captain_kill_first_body: String = "captain_kill_first_body"
@export var captain_kill_second_body: String = "captain_kill_second_body"
@export var captain_kill_third_body: String = "captain_kill_third_body"
@export var captain_walk_to_first_body: String = "captain_walk_to_first_body"
@export var captain_walk_to_second_body: String = "captain_walk_to_second_body"
@export var captain_walk_to_third_body: String = "captain_walk_to_third_body"
@export var walk_to_brad: String = "walk_to_brad"
#captain dialogue names
@export var captain_spare_fish_guy: DialogueResource
@export var captain_spare_wino_mom: DialogueResource
@export var captain_spare_frat_guy: DialogueResource
@export var captain_spare_brad: DialogueResource
@export var captain_kill_fish_guy: DialogueResource
@export var captain_kill_wino_mom: DialogueResource
@export var captain_kill_frat_guy: DialogueResource
@export var captain_kill_brad: DialogueResource

var player: PlayerCharacter
var player_data: PlayerData

signal dialogue_requested(dialogue_name: String)
signal cutscene_complete

func build() -> void:
	pass

func bind_dependencies(player_local: PlayerCharacter) -> void:
	player = player_local

func setup() -> void:
	anim_tree.connect("animation_finished", _animation_finished)
	anim_tree.connect("animation_started", _animation_started)
	player_data = player.get_player_data()
	#spare dialogues
	captain_spare_fish_guy.connect("dialogue_ended", _advance_to_second_body)
	captain_spare_wino_mom.connect("dialogue_ended", _advance_to_third_body)
	captain_spare_frat_guy.connect("dialogue_ended", _advance_to_brad)
	#kill dialogues
	captain_kill_fish_guy.connect("dialogue_ended", _kill_first_body)
	captain_kill_wino_mom.connect("dialogue_ended", _kill_second_body)
	captain_kill_frat_guy.connect("dialogue_ended", _kill_third_body)
	#emit signal at end
	captain_spare_brad.connect("dialogue_ended", cutscene_complete.emit)
	captain_kill_brad.connect("dialogue_ended", cutscene_complete.emit)

#-----------animation handlers ----------#

func start_monologue() -> void:
	monster.set_active()
	anim_tree.active = true
	self._trigger_captain_walk_anim()

#after captain is in position call the correct dialogues
func _animation_finished(anim_name_local: StringName) -> void:
	match anim_name_local:
		captain_walk_to_first_body:
			if player_data.get_narced_on_fish_guy():
				emit_signal("dialogue_requested", captain_kill_fish_guy)
			else:
				emit_signal("dialogue_requested", captain_spare_fish_guy)	
			monster.play_anim(sword_resting_anim_name)
		captain_walk_to_second_body:
			if player_data.get_narced_on_wino_mom():
				emit_signal("dialogue_requested", captain_kill_wino_mom)
			else:
				emit_signal("dialogue_requested", captain_spare_wino_mom)
			monster.play_anim(sword_resting_anim_name)	
		captain_walk_to_third_body:
			if player_data.get_narced_on_frat_guy():
				emit_signal("dialogue_requested", captain_kill_frat_guy)
			else:
				emit_signal("dialogue_requested", captain_spare_frat_guy)	
			monster.play_anim(sword_resting_anim_name)
		walk_to_brad:
			if player_data.get_perfect_surveys():
				emit_signal("dialogue_requested", captain_spare_brad)
			else:
				emit_signal("dialogue_requested", captain_kill_brad)
			monster.play_anim(sword_resting_anim_name)	

#when animation starts, animate the captain correctly
func _animation_started(anim_name_local: StringName) -> void:
	match anim_name_local:
		#walking
		captain_walk_to_first_body:
			monster.play_anim(threat_walk_anim_name)
		captain_walk_to_second_body:
			monster.play_anim(threat_walk_anim_name)
		captain_walk_to_third_body:
			monster.play_anim(threat_walk_anim_name)
		walk_to_brad:
			monster.play_anim(threat_walk_anim_name)
		#killing
		captain_kill_first_body:
			monster.play_anim(sword_slash_anim_name)	
		captain_kill_second_body:
			monster.play_anim(sword_slash_anim_name)
		captain_kill_third_body:
			monster.play_anim(sword_slash_anim_name)

#-----------public animation methods called after dialogue ---------#

func _kill_first_body() -> void:
	anim_tree.set("parameters/conditions/kill_first_body", true)

func _kill_second_body() -> void:
	anim_tree.set("parameters/conditions/kill_second_body", true)

func _kill_third_body() -> void:
	anim_tree.set("parameters/conditions/kill_third_body", true)

func _advance_to_second_body() -> void:
	anim_tree.set("parameters/conditions/walk_to_second_body", true)

func _advance_to_third_body() -> void:
	anim_tree.set("parameters/conditions/walk_to_third_body", true)

func _advance_to_brad() -> void:
	anim_tree.set("parameters/conditions/end", true)

#--------captain animations called via animations -----------------#

func _trigger_captain_walk_anim() -> void:
	monster.play_anim(threat_walk_anim_name)

func _trigger_captain_sword_idle_anim() -> void:
	monster.play_anim(sword_resting_anim_name)

func _trigger_captain_slash_anim() -> void:
	monster.play_anim(sword_slash_anim_name)