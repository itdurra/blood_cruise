class_name UIMessage extends Control

#generic message on screen class

@onready var description: Label = %description

func bind_dependencies() -> void:
	pass

func build() -> void:
	pass

func setup() -> void:
	self.hide()

func hide_ui() -> void:
	self.hide()

func show_ui() -> void:
	self.show()

#override this
func update_ui(text_local: String) -> void:
	description.text = text_local