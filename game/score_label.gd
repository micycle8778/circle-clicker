class_name ScoreLabel
extends Label

@onready var desired_scale: float = _compute_desired_scale()

var score: int = 0:
	set(v):
		score = v
		_update_text()
		desired_scale = _compute_desired_scale()
		scale = Vector2.ONE * desired_scale * 1.2

func _compute_desired_scale() -> float:
	return remap(score, 0, 10000, .3, .7)

func _update_text() -> void:
	text = str(score)

func _ready() -> void:
	_update_text()

func _process(delta: float) -> void:
	scale = Vector2.ONE * Autoload.exp_decay(scale.x, desired_scale, 10, delta)
