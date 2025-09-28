extends Label

signal timeout

@export_range(10, 120, 1.) var duration: float = 45.
@onready var clock := duration

func _update_text():
	text = "Time Left: %d" % ceil(clock)

func _ready() -> void:
	_update_text()
	
func _process(delta: float) -> void:
	clock -= delta
	_update_text()
	
	if clock <= 0:
		timeout.emit()
		process_mode = Node.PROCESS_MODE_DISABLED
