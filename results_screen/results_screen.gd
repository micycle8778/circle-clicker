extends CanvasLayer

const SCREEN_HEIGHT := 648
@onready var parent: Control = %Parent

var mid_transition := false

func _ready() -> void:
	%ScoreLabel.text = "Score: %d" % Autoload.score
	
	if get_tree().current_scene != self:
		mid_transition = true
		parent.position.y = SCREEN_HEIGHT
		var tween := create_tween()
		tween.set_trans(Tween.TRANS_EXPO)
		tween.set_ease(Tween.EASE_OUT)
		tween.tween_property(parent, "position:y", 0, 1)
		
		await tween.finished
		
		get_tree().current_scene.queue_free()
		get_tree().current_scene = self
		mid_transition = false

func _on_button_pressed() -> void:
	if not mid_transition:
		get_tree().change_scene_to_file("res://game/game.tscn")
