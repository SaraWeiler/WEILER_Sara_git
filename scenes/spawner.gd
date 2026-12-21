extends Node2D

#Objectif:
#faire apparaitre des objets choisis aléatoirement dans une liste
#à 3 lieux de spawns s'il n'y a pas d'objets détectés et après un délai
#aléatoire compris entre 3 et 10 secondes. Chaque spawn est indépendant


@onready var spawner_array: Array[Area2D] = [$Spawner1, $Spawner2, $Spawner3]
@onready var objects_array: Array[String] = ["montre", "bague", "Ipad", "billet", "lingot"]

func _ready() -> void:
	spawning_object()



#nécessaire d'intégrer spawner_process() dans spawning_object()
#pour que les 3 spawners exécutent simultanément le code

func spawning_object():
	for spawner in spawner_array:
		spawner_process(spawner)
		
func spawner_process(spawner: Area2D):
		var spawning_timer: int = randi_range(3,10)
		print("durée aléatoire: ", spawning_timer)
		if is_spawner_free(spawner) == true:
			await get_tree().create_timer(spawning_timer).timeout
			print("J'ai pioché un objet du tableau au hasard: ", objects_array[randi_range(0,objects_array.size()-1)])


#fonction qui vérifie s'il y a un objet présent dans la zone du spawn
func is_spawner_free(spawner: Area2D)->bool:
	
	#fonction qui crée un tableau d'objets détectés dans la zone.
	#Je peux utiliser la fonction get_overlapping_bodies() dans un node2D car
	#j'ai indiqué en argument que la variable spwaner est un Area2D
	var item_detected: Array = spawner.get_overlapping_bodies()
	for item in item_detected:
		if item.is_in_group("Precious_Object"):
			return false
	return true
