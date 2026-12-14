extends NPC

func build() -> void:
	super.build()
	self.hide()

#for enabling animations of NPC
func set_active() -> void:
	super.set_active()

	self.show()

#for disabling animations of NPC
func set_inactive() -> void:
	super.set_inactive()

	self.hide()