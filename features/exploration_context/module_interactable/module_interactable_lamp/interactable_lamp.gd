extends Interactable

#class for handling interactions from an Area3D
#includes a GUI

@onready var outline: MeshInstance3D = %outline
@onready var light_bulb: OmniLight3D = %light_bulb

func _setup_continued() -> void:
	outline.hide()
	light_bulb.visible = false

func _handle_area_entered(area: Area3D) -> void:
	super._handle_area_entered(area)
	outline.show()

func _handle_area_exited(area: Area3D) -> void:
	super._handle_area_exited(area)
	outline.hide()

#handle input during a collision
func _handle_input(event: InputEvent) -> void:
	if event.is_action_pressed("Interact"):
		light_bulb.visible = !light_bulb.visible
