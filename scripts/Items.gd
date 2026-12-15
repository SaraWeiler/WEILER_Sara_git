class_name Items
extends Node

var effect_value: int
var effect_type_array: Array[String] = ["sleep", "hunger", "entertainment", "money"]
var effect_type: String
enum ItemType {FOOD = 0, TOY = 1, SCREEN = 2, PRECIOUS_OBJECT = 3}
@export var item: ItemType

func set_stats_from_item_type():
	#pas match ItemType, car sinon on comparerait le nom de mon enum
	#avec ses constantes, or on veut comparer les constantes de mon
	#enum avec la valeur que prend item
	match item:
		ItemType.FOOD:
			effect_value = 20
			effect_type= effect_type_array[1]
		ItemType.TOY:
			effect_value = 10
			effect_type= effect_type_array[2]
		ItemType.SCREEN:
			effect_value = 50
			effect_type= effect_type_array[2]
		ItemType.PRECIOUS_OBJECT:
			effect_value = 30
			effect_type = effect_type_array[3]

#définir lieu de spawn

func _ready() -> void:
	item = ItemType.SCREEN
	set_stats_from_item_type()
	print("écran: ", effect_type, ", ", effect_value)
	item = ItemType.FOOD
	set_stats_from_item_type()
	print("nourriture: ", effect_type, ", ", effect_value)
