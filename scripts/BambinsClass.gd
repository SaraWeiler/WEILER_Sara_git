class_name Bambin
extends CharacterBody2D



var hunger: int=100 :
	set(value):
		hunger = clampi(value, 0, 100)
	get:
		return hunger
		
@export var hunger_modifier: float = 1.0



var sleep: int = 100:
	set(value):
		sleep = clampi(value, 0, 100)
	get:
		return sleep
		
@export var sleep_modifier: float = 1.0



var entertainment: int = 100:
	set(value):
		entertainment = clampi(value, 0, 100)
	get:
		return entertainment
		
@export var entertainment_modifier: float = 1.0



var patience: int = 100:
	set(value):
		patience = clampi(value, 0, 100)
	get:
		return patience
		
@export var patience_modifier: float = 1.0


var speed: int = 200
var direction: float = 1.0

@export var time_sec: float = 1.0





func decrease_in_patience_timer():
	print(patience) 
	while patience >0:
		print("Start")
		await get_tree().create_timer(time_sec).timeout
		patience -=1
		print ("niveau de patience:", patience)
	print("patience épuisée")
	
	
func decrease_in_hunger_timer():
	print(hunger) 
	while hunger >0:
		print("Start")
		await get_tree().create_timer(time_sec).timeout
		hunger -=1
		print ("niveau de faim:", hunger)
	print("faim épuisée")	 


	
	
