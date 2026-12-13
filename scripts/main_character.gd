extends  CharacterBody2D

var gravity: int = 2500
var jump_speed: int = -1000
var walk_speed: int = 350

func jump():
	if is_on_floor() and Input.is_action_just_pressed("jump"):
		velocity.y= jump_speed
	if Input.is_action_pressed("move_right")	:
		velocity.x += walk_speed
	if Input.is_action_pressed("move_left"):
		velocity.x -= walk_speed
	
func _physics_process(delta):
	var direction = Input.get_axis("move_left", "move_right")
	velocity.x= direction*400
	velocity.y += gravity*delta
	jump()
	move_and_slide()
