#Lucien

extends Bambin

@onready var lucien_spawn: Node2D = %Lucien_spawn
var lucien_spawn_position: Vector2
var distance_traveled: Vector2


func _ready() -> void:
	lucien_spawn_position = %Lucien_spawn.global_position
	print("position de Lucien au spawn: ", lucien_spawn_position)
	
#Lucien se déplace vers la gauche progressivement
func _physics_process(delta: float) -> void:
	Lucien_movement(delta)
	

func Lucien_movement(delta: float):
	position+= Vector2(3,0)*delta*direction
	distance_traveled = global_position - lucien_spawn_position
	
	print("position actuelle", position.x)
	print("position initiale", lucien_spawn_position.x)
	print("distance parcourue",distance_traveled.x)
	print('direction: ', direction)
	
	if distance_traveled.x >= 20  and direction==1:
		direction *=-1.0
		print("Je fais demi-tour")
	if distance_traveled.x <= -20 and direction==-1: 
		direction*= -1.0
		
#le direction ==1/==-1 permet de s'assurer que Lucien ne réalise pas un 2e
#demi-tour en étant à 20 ou -20 ou un peu plus loin que la limite	
		
	


		
