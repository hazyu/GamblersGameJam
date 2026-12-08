extends Node2D

@onready var win_lose_label: Label = $Control/WinLoseLabel

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func _on_button_pressed() -> void:
	randomize()
	var win = randi_range(0, 100)
	if win < 85:
		win_lose_label.text = "WIN"
		Globals.money += 25
	else:
		win_lose_label.text = "LOSE"
		Globals.money -= 50
