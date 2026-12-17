class_name HUD
extends CanvasLayer

signal game_over


@onready var progress_bar: ProgressBar = %ProgressBar
@onready var madison: Bambin = get_node("../Madison") 
@onready var precious_object: Money = $"../Précious_Object"
#variable temporaire définie pour faire référence au precious-objet instancié
#manuellement
@onready var precious_object2: Money = $"../Précious_Object2"
@onready var money_score_label: Label = %MoneyScoreLabel

var money_score: int =0


func _ready() -> void:
	madison.patience_level.connect(on_patience_change)
	on_patience_change(madison.patience)
	precious_object.pickup_precious_object.connect(money_update)
	#fonction temporaire définie pour connecter le precious_object instancié
	#manuellement au signal émis et pour exécuter la fonctionmoney_update()
	precious_object2.pickup_precious_object.connect(money_update)
	#ce qui est entre () est la fonction qui va recevoir les infos
	#du signal
	
func on_patience_change(patience):
	#print("Valeur reçue par le HUD: ", madison.patience)
	%ProgressBar.value = patience
	if madison.patience <= 0:
		game_over.emit()

func money_update(effect_type, effect_value):
	money_score += effect_value
	var new_score: int = money_score
	%MoneyScoreLabel.text = str(new_score)
	print(effect_type)
