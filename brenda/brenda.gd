extends Area2D
class_name Brenda

signal on_click
signal game_over

var hovering = false
var should_move = true
var time = 0

var starting_position: Vector2

@onready var animation_player: AnimationPlayer = $AnimationPlayer

func _ready() -> void:
	starting_position = position

func _on_mouse_entered() -> void:
	hovering = true

func _on_mouse_exited() -> void:
	hovering = false

func _physics_process(delta: float) -> void:
	time += delta
	if hovering and Input.is_action_just_pressed("click_on_coworker"):
		emit_signal("on_click")
		time = 0
	
	if visible and should_move:
		position.x -= 150 * delta
		position.y = 150 -((sin(time * 16) + 1) / 2) * 128

func _on_walk_end() -> void:
	print("Game Over!")
	emit_signal("game_over")
	should_move = false
