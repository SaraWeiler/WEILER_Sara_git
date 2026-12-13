class_name Bambin
extends CharacterBody2D




var speed: int = 200
var direction: float = 1.0
@export var time_sec: float = 1.0

signal patience_level(patience: int)

var patience: int = hunger + sleep + entertainment
		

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




func decrease_in_patience_timer():
	#print(patience) 
	#while patience >0:
		#print("Start")
		#await get_tree().create_timer(time_sec).timeout
		#patience -=1
		#print ("niveau de patience:", patience)
	#print("patience épuisée")
	decrease_in_hunger_timer()
	decrease_in_entertainment_timer()
	decrease_in_sleep_timer()
	
	
	
	
func decrease_in_hunger_timer():
	print(hunger) 
	while hunger >0:
		print("Start")
		await get_tree().create_timer(time_sec).timeout
		hunger -=1
		print ("niveau de faim:", hunger)
	print("faim épuisée")	 

func decrease_in_entertainment_timer():
	print(entertainment) 
	while entertainment >0:
		print("Start")
		await get_tree().create_timer(time_sec).timeout
		entertainment -=1
		print ("niveau de divertissement:", entertainment)
	print("divertissement épuisé")	 


func decrease_in_sleep_timer():
	print(sleep) 
	while sleep >0:
		print("Start")
		await get_tree().create_timer(time_sec).timeout
		sleep -=1
		print ("niveau de fatigue:", sleep)
	print("fatigue épuisée")	
	patience_level.emit(patience)
	
