extends Camera2D

func _process(delta: float) -> void:
	offset = Autoload.exp_decay(offset, Vector2.ZERO, 5, delta)
