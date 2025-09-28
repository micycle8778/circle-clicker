class_name ScoreLabel
extends Label

var score: int = 0:
	set(v):
		score = v
		_update_text()

func _update_text() -> void:
	text = "Score: %d" % score

func _ready() -> void:
	_update_text()
