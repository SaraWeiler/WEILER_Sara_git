extends Node2D


@onready var hud: HUD = %HUD
@onready var lucien: CharacterBody2D = %Lucien
@onready var madison: CharacterBody2D = %Madison
@onready var character: CharacterBody2D = %MainCharacter


func _ready() -> void:
	madison.patience_level.connect(HUD)


	
#définir lieu de spawn de Madison


#définir lieu de spwan de Lucien
