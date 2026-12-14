extends NPC

@onready var bar: MeshInstance3D = %bar
@onready var blade: MeshInstance3D = %blade

func setup() -> void:
    super.setup()

    self.hide_sword()
    self.show_weights()

#when anim is finished go to default idle anim
func _animation_finished(_anim_name_local: String ) -> void:
    super._animation_finished(_anim_name_local)

    if _anim_name_local == "lifting":
        self.show_sword()
        self.hide_weights()


func hide_sword() -> void:
    blade.hide()

func show_sword() -> void:
    blade.show()

func show_weights() -> void:
    bar.show()

func hide_weights() -> void:
    bar.hide()
