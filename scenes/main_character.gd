extends  CharacterBody2D

func _physics_process(delta):
	var direction = Input.get_axis("move_left", "move_right")
	velocity.x= direction*400
	move_and_slide()
