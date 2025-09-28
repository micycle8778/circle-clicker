class_name Circle
extends Area2D

func _on_input_event(_viewport: Node, event: InputEvent, _shape_idx: int) -> void:
	if event is InputEventMouseButton:
		# if we've been clicked!
		if event.button_index == MOUSE_BUTTON_LEFT and event.pressed:
			queue_free()
			
			Game.instance.circle_clicked.emit(self)
			
			var particles_scene: PackedScene = load("res://circle/click_particles.tscn")
			var particles := particles_scene.instantiate()
			
			particles.position = position
			get_parent().add_child(particles)
			
