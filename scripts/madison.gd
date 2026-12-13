extends Bambin



#définir déplacement de gauche à droite dans la pièce
func _process(delta: float) -> void:
	velocity.x = direction*speed
	move_and_slide()
	if is_on_wall():
		direction *=-1
	
	
	
