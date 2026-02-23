extends Node2D

@onready var crops_label : Label = $Crops
@onready var money_label : Label = $Money
@onready var game_timer : Timer = $Timer

var crops_amount : int = 0
var money_amount : int = 0

func _on_timer_timeout() -> void:
	crops_amount += 1
	update_labels()

func _on_button_pressed() -> void:
	money_amount += crops_amount
	crops_amount = 0
	update_labels()

func update_labels():
	crops_label.text = "Crops: " + str(crops_amount)
	money_label.text = "Money: $" + str(money_amount)
