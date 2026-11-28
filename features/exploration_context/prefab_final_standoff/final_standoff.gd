class_name FinalStandoff extends Node3D

@export var throwables: Array[Throwable]
@export var movement_speed: float = 1.0
@export var sprint_speed: float = 2.0
#captain anim names
@export var stabbing_anim_name: String = "stabbing_001"
@export var idle_anim_name: String = "idle_001"
@export var threat_walk_anim_name: String = "threat_walk_001"
@export var sword_resting_anim_name: String = "sword_resting_001"
@export var sword_slash_anim_name: String = "slash_001"
#player anim names
@export var player_fall_over_anim_name: StringName = "fall_over"
@export var player_death_anim_name: String = "death_fade_to_black"

@onready var path_follow: PathFollow3D = %PathFollow3D
@onready var monster: NPC = %captain_cruz
#area3D's
@onready var run_faster: Area3D = %run_faster
@onready var player_caught: Area3D = %player_caught
@onready var hurtbox: Area3D = %hurtbox
#collision boxes
@onready var run_faster_col: CollisionShape3D = %run_faster_col
@onready var player_caught_col: CollisionShape3D = %player_caught_col
@onready var hurtbox_col: CollisionShape3D = %hurtbox_col
#animations
@onready var anim_tree: AnimationTree = %anim_tree
@onready var animation_manager: FinalStandoffAnimationHandler = %animation_manager

var follow_path_enabled: bool = false
var sprint_path_enabled: bool = false
var player_caught_flag: bool = false

var player: PlayerCharacter
var player_data: PlayerData

signal game_over
signal monster_defeated

func build() -> void:
	pass

func bind_dependencies(player_local: PlayerCharacter) -> void:
	player = player_local

func setup() -> void:
	run_faster.connect("area_entered", _start_sprint)
	player_caught.connect("area_entered", _player_caught)
	hurtbox.connect("area_entered", _monster_defeated)
	run_faster.connect("area_exited", _end_sprint)

	player_data = player.get_player_data()
	self._mount_animation_manager()

#sprint or walk
func _physics_process(delta: float) -> void:
	if follow_path_enabled:
		path_follow.progress += movement_speed * delta
	elif sprint_path_enabled:
		path_follow.progress += sprint_speed * delta

func trigger_final_standoff_cutscene() -> void:
	animation_manager.start_monologue()

#activate standoff
func trigger_final_standoff() -> void:
	follow_path_enabled = true
	#monster.set_active() 
	monster.play_anim(threat_walk_anim_name)
	setup_throwables()

func setup_throwables() -> void:
	for throwable in throwables:
		throwable.build()
		throwable.bind_dependencies(player, null)
		throwable.setup()

#TODO: reset all variables
func reset_standoff() -> void:
	self._enable_collision()
	follow_path_enabled = true
	monster.set_active() 
	monster.play_anim(threat_walk_anim_name)

#-----------ai behavior triggered by signals---------------#

func _player_caught(_area_local: Area3D) -> void:
	if player_caught_flag:
		return
	player_caught_flag = true

	#disable movement
	follow_path_enabled = false
	sprint_path_enabled = false
	player.game_over()
	self._disable_collision()
	#anim player
	player.play_anim(player_fall_over_anim_name)
	player.anim_player.connect("animation_finished", _player_falls_over)

#triggered by animation finished
func _player_falls_over(anim_name_local: StringName) -> void:
	if anim_name_local == player_fall_over_anim_name:
		#animations
		player.play_anim(player_death_anim_name)
		monster.play_anim(stabbing_anim_name)
		#warp
		var jumpscare_location: Node3D = player.get_jumpscare_location()
		self.move_node(monster, jumpscare_location)
		monster.rotation = Vector3(0,0,0)
		monster.position = Vector3(0,0,0)
		#remove this
		#var jumpscare_location: Node3D = player.get_jumpscare_location()
		#monster.global_position = jumpscare_location.global_position
		#monster.global_rotation = jumpscare_location.global_rotation

		#signal
		emit_signal("game_over")

func _monster_defeated(_area_local: Area3D) -> void:
	emit_signal("monster_defeated")
	print("yay")

#logic for captain turning around
func _turn_around() -> void:
	pass

func _start_follow(_area_local: Area3D) -> void:
	follow_path_enabled = true
	monster.play_anim(threat_walk_anim_name)

func _end_follow(_area_local: Area3D) -> void:
	follow_path_enabled = false
	monster.play_anim(idle_anim_name)

func _start_sprint(_area_local: Area3D) -> void:
	sprint_path_enabled = true

func _end_sprint(_area_local: Area3D) -> void:
	sprint_path_enabled = false

#-----------helpers--------------------#

func _disable_collision() -> void:
	run_faster_col.disabled = false
	player_caught_col.disabled = false
	hurtbox_col.disabled = false

func _enable_collision() -> void:
	run_faster_col.disabled = true
	player_caught_col.disabled = true
	hurtbox_col.disabled = true

func move_node(node: NPC, new_parent: Node3D): # node - the node that you want to move, new_parent - where you want to move the node
	node.get_parent().remove_child(node) # Get node's parent and remove node from it    
	new_parent.add_child(node) # Add node to new parent as a child  

func _mount_animation_manager() -> void:
	animation_manager.build()
	animation_manager.bind_dependencies(player)
	animation_manager.setup()
	animation_manager.connect("cutscene_complete", trigger_final_standoff)
