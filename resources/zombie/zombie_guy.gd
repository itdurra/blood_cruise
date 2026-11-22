extends NPC

@onready var small_vomit_particles: GPUParticles3D = %small_vomit_particles
@onready var large_vomit_particles: GPUParticles3D = %large_vomit_particles

func emit_small_vomit_particles() -> void:
	small_vomit_particles.emitting = true

func emit_large_vomit_particles() -> void:
	large_vomit_particles.emitting = true