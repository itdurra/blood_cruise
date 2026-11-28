class_name PlayerCharacter extends CharacterBody3D

@onready var player_camera: Camera3D = %player_camera
@onready var flashlight: OmniLight3D = %flashlight
@onready var flashlight_texture: TextureRect = %flashlight_texture
@onready var jumpscare_location: Node3D = %jumpscare_location
@onready var object_location: Node3D = %object_location
@onready var anim_player: AnimationPlayer = %anim_player

#movement
@export var speed: float = 2.0
@export var sprint_mult: float = 2.0
@export var TILT_LOWER_LIMIT: float = deg_to_rad(-90.0)
@export var TILT_UPPER_LIMIT: float = deg_to_rad(90.0) 
@export var flashlight_delay: float = 2.0

var mouse_sensitivity: float = 0.5 
var is_disabled: bool = false
var is_sprinting: bool = false

var _mouse_input : bool = false
var _mouse_rotation : Vector3
var _rotation_input : float
var _tilt_input : float
var _player_rotation : Vector3
var _camera_rotation : Vector3

var player_data: PlayerData

func build() -> void:
	#build any services or other variables that we need in this context
	pass

func bind_dependencies(player_data_local: PlayerData) -> void:
	player_data = player_data_local

func setup() -> void:
	# at this point, we have all dependencies resolved, and so we can do any
	# setup that requires those, e.g. connect signals and use factories etc.
	Input.mouse_mode = Input.MOUSE_MODE_CAPTURED

	#setup camera/mosue sens
	self._update_settings()
	player_data.connect("player_data_changed", _update_settings)
	self.turn_off_flashlight()

#-------------getters----------------------#

func get_player_data() -> PlayerData:
	return player_data

func get_player_camera() -> Camera3D:
	return player_camera

#for warping jumpscares
func get_jumpscare_location() -> Node3D:
	#self._reset_camera_rotation()
	return jumpscare_location

#for warping throwable objects
func get_object_location() -> Node3D:
	return object_location

#-----------update settings----------------#

func _update_settings() -> void:
	self._update_camera_fov()
	self._update_mouse_sensitivity()

func _update_camera_fov() -> void:
	player_camera.fov = player_data.get_camera_fov()

func _update_mouse_sensitivity() -> void:
	mouse_sensitivity = player_data.get_mouse_sens()

#------------game logic---------------------#

func game_over() -> void:
	self.disable_player()
	#TODO: add fade to black + blood

func play_anim(anim_name_local: String) -> void:
	if anim_player && anim_player.has_animation(anim_name_local):
		anim_player.play(anim_name_local)

#turn on flashlight with a slight delay
func turn_on_flashlight() -> void:
	await get_tree().create_timer(flashlight_delay).timeout
	flashlight.show()
	flashlight_texture.show()

#turn off flashlight
func turn_off_flashlight() -> void:
	flashlight.hide()
	flashlight_texture.hide()

#for when player has no movement options
func disable_player() -> void:
	is_disabled = true

#for when player has full movement options
func enable_player() -> void:
	is_disabled = false

#----------------movement--------------------#

func _physics_process(delta: float) -> void:
	if is_disabled:
		return

	_update_camera(delta)

	# Add the gravity.
	if not is_on_floor():
		velocity += get_gravity() * delta

	if Input.is_action_just_pressed("Sprint"):
		is_sprinting = true
	
	if Input.is_action_just_released("Sprint"):
		is_sprinting = false

	var input_dir: Vector2 = Input.get_vector("Left", "Right", "Forward", "Back")
	var direction: Vector3 = (transform.basis * Vector3(input_dir.x, 0, input_dir.y)).normalized()
	
	#add sprint
	var current_speed: float = speed
	if is_sprinting:
		current_speed *= sprint_mult

	if direction:
		velocity.x = direction.x * current_speed
		velocity.z = direction.z * current_speed
	else:
		velocity.x = move_toward(velocity.x, 0, current_speed)
		velocity.z = move_toward(velocity.z, 0, current_speed)

	move_and_slide()

func _unhandled_input(event):
	_mouse_input = event is InputEventMouseMotion
	if _mouse_input :
		_rotation_input = -event.relative.x * mouse_sensitivity
		_tilt_input = -event.relative.y * mouse_sensitivity

func _update_camera(delta):
	_mouse_rotation.x += _tilt_input * delta
	_mouse_rotation.x = clamp(_mouse_rotation.x, TILT_LOWER_LIMIT, TILT_UPPER_LIMIT)
	_mouse_rotation.y += _rotation_input * delta
	
	_player_rotation = Vector3(0.0,_mouse_rotation.y,0.0)
	_camera_rotation = Vector3(_mouse_rotation.x,0.0,0.0)
	
	player_camera.transform.basis = Basis.from_euler(_camera_rotation)
	player_camera.rotation.z = 0.0
	
	global_transform.basis = Basis.from_euler(_player_rotation)
	
	_rotation_input = 0.0
	_tilt_input = 0.0