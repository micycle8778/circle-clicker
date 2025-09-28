extends Node

var score: int = 99999

func exp_decay(a: Variant, b: Variant, decay: float, dt: float) -> Variant:
	return b + (a - b) * exp(-decay * dt)
