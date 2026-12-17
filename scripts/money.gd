extends Items

class_name Money



signal pickup_precious_object

@onready var player: CharacterBody2D = %MainCharacter


func get_money():
	#émission d'un signal vers le HUD
	pickup_precious_object.emit(effect_type, effect_value)
	queue_free()


 #fonction qui définit ce qui arrive quand un objet rentre dans la zone de
#détection de l'objet précieux 
func _on_body_entered(body: Node2D) -> void:
	if body.is_in_group("Joueur"):
		get_money()
		print("joueur détecté")
		
	
	
	
