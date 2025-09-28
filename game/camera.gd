extends Camera2D

func exp_decay(a: Variant, b: Variant, decay: float, dt: float) -> Variant:
	return b + (a - b) * exp(-decay * dt)

func _process(delta: float) -> void:
	offset = exp_decay(offset, Vector2.ZERO, 5, delta)
