extends Bambin



#définir déplacement de gauche à droite dans la pièce
func _process(_delta: float) -> void:
	velocity.x = direction*speed
	move_and_slide()
	if is_on_wall():
		direction *=-1
	
func _ready() -> void:
	decrease_in_entertainment_timer()
	decrease_in_hunger_timer()
	decrease_in_sleep_timer()
	
