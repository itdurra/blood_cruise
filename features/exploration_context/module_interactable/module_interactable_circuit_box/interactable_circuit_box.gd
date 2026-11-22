extends Interactable

#circuit box that turns off/on all lights

@onready var outline: MeshInstance3D = %outline

@onready var sparks_particles: GPUParticles3D = %sparks_particles
@onready var sparks_sound: AudioStreamPlayer3D = %sparks_sound
@onready var power_failure_sound: AudioStreamPlayer = %power_failure_sound
@onready var anim_player: AnimationPlayer = %anim_player

var anim_name_kill_power: String = "kill_power"
var anim_name_restore_power: String = "restore_power"
var anim_name_open_door: String = "open_door"
var anim_name_close_door: String = "close_door"

var door_open: bool = false
var power_on: bool = true

func _setup_continued() -> void:
	outline.hide()
	self._restore_power(false)

func trigger_effect() -> void:
	self.kill_power()

func kill_power() -> void:
	#effects
	sparks_particles.emitting = true
	sparks_sound.play()
	power_failure_sound.play()
	#anim
	self._play_anim(anim_name_kill_power)
	player.turn_on_flashlight()
	lights.hide()
	#flag
	power_on = false

func _restore_power(send_signal: bool) -> void:
	#effects
	sparks_particles.emitting = false
	sparks_sound.stop()
	#signal
	if send_signal:
		emit_signal("interaction_triggered") #from parent class interaction
	#anim
	self._play_anim(anim_name_restore_power)
	player.turn_off_flashlight()
	lights.show()
	#flag
	power_on = true

#helper
func _play_anim(anim_name_local: String) -> void:
	if anim_player && anim_player.has_animation(anim_name_local):
		anim_player.play(anim_name_local)

func _handle_area_entered(_area: Area3D) -> void:
	ui_interactable.show()
	outline.show()

func _handle_area_exited(_area: Area3D) -> void:
	ui_interactable.hide()
	outline.hide()

#handle input during a collision
func _handle_input(event: InputEvent) -> void:
	if event.is_action_pressed("Interact"):
		if power_on:
			if door_open:
				self._play_anim(anim_name_close_door)
				door_open = false
			else:
				self._play_anim(anim_name_open_door)
				door_open = true
		else:
			if door_open:
				self._restore_power(true)
			else:
				self._play_anim(anim_name_open_door)
				door_open = true