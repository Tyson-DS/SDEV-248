extends CharacterBody2D
signal picked_up


	

func _on_area_2d_body_entered(body: Node2D) -> void:
	if body.is_in_group("player"):
		picked_up.emit()
		queue_free()
		
