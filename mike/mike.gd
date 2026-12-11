extends Area2D
class_name Mike

signal on_click
signal on_game_over(name: String)

var starting_position: Vector2
var hovering = false
var amount = 0

func _ready() -> void:
	starting_position = position

func _process(_delta: float) -> void:
	if hovering and Input.is_action_just_pressed("click_on_coworker"):
		emit_signal("on_click")
	
	if amount >= 3:
		Globals.game_over = true
		emit_signal("on_game_over", "mike")
	

func _on_mouse_entered() -> void:
	hovering = true


func _on_mouse_exited() -> void:
	hovering = false
