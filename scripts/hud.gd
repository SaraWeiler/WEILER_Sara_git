class_name HUD
extends CanvasLayer

signal game_over


@onready var progress_bar: ProgressBar = %ProgressBar
@onready var madison: Bambin = get_node("../Madison") 


func _ready() -> void:
	madison.patience_level.connect(on_patience_change)
	on_patience_change(madison.patience)

	
func on_patience_change(patience):
	print("Valeur reçue par le HUD: ", madison.patience)
	%ProgressBar.value = patience

	if madison.patience <= 0:
		game_over.emit()
