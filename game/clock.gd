extends Label

signal timeout

@export_exp_easing var big_clock_exp: float = 1.
@export_range(10, 120, 1.) var duration: float = 45.
@onready var clock := duration

@onready var big_clock: Label = %BigClock

func _update_text():
	text = str(int(ceil(clock)))

func _ready() -> void:
	_update_text()
	
func _process(delta: float) -> void:
	clock -= delta
	_update_text()
	
	if clock < 9:
		big_clock.show()
		
		var t := ease(fmod(clock, 1.), big_clock_exp)
		big_clock.text = str(int(ceil(clock)))
		big_clock.scale = Vector2.ONE * lerpf(.8, 1., t)
		big_clock.modulate = lerp(Color.TRANSPARENT, Color.WHITE, t)
	
	if clock <= 0:
		big_clock.hide()
		timeout.emit()
		process_mode = Node.PROCESS_MODE_DISABLED
