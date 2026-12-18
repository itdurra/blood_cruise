class_name RootContext extends Node

enum SubContext {
	GameContext,
	MenuContext,
}

@export var game_scene: PackedScene
@export var menu_scene: PackedScene
@export var player_data: PlayerData

@onready var custom_arrow = %custom_arrow

var current_subcontext: SubContext
var current_subcontext_node: Node

func _ready() -> void:
	self.build()
	self.bind_dependencies()
	self.setup()

func build() -> void:
	#build any services or other variables that we need in this context
	pass

func bind_dependencies() -> void:
	# pass in and bind any dependencies that this context needs from parent
	pass

func setup() -> void:
	# at this point, we have all dependencies resolved, and so we can do any
	# setup that requires those, e.g. connect signals and use factories etc.
	self._mount_custom_mouse()
	self.mount_menu()

func mount_game() -> void:
	#tear down old subcontext
	if current_subcontext_node:
		current_subcontext_node.queue_free()

		#may require other teardown steps

	#build new subcontext
	current_subcontext = SubContext.GameContext
	current_subcontext_node = game_scene.instantiate()
	add_child(current_subcontext_node)

	var game_subcontext: GameContext = current_subcontext_node as GameContext
	if game_subcontext == null:
		printerr("Missing subcontext")
		return

	game_subcontext.build()
	game_subcontext.bind_dependencies(player_data)
	game_subcontext.setup()

	game_subcontext.connect("return_to_main_menu", mount_menu)

func mount_menu() -> void:
	#tear down old subcontext
	if current_subcontext_node:
		current_subcontext_node.queue_free()

	#build new subcontext
	current_subcontext = SubContext.MenuContext
	current_subcontext_node = menu_scene.instantiate()
	add_child(current_subcontext_node)

	var menu_subcontext: MenuContext = current_subcontext_node as MenuContext
	if menu_subcontext == null:
		printerr("Missing subcontext")
		return

	menu_subcontext.build()
	menu_subcontext.bind_dependencies(player_data)
	menu_subcontext.setup()

	menu_subcontext.connect("start_game_requested", mount_game)
	
func _mount_custom_mouse() -> void:
	custom_arrow.build()
	custom_arrow.bind_dependencies()
	custom_arrow.setup()
