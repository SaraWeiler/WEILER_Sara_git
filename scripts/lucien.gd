#Lucien

extends Bambin



func _ready() -> void:
	pass
	
#Lucien se déplace vers la gauche progressivement
func _process(delta: float) -> void:
	position+= Vector2(-3,0)*delta

	
