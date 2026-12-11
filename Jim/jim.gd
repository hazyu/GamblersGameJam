extends Area2D
class_name Jim

signal on_click
signal on_game_over(name: String)

var hovering = false
var should_move = true
var time = 0
var can_jumpscare = false

var starting_position: Vector2

@onready var animation_player: AnimationPlayer = $AnimationPlayer
var front_scene: FrontScene

func _ready() -> void:
	starting_position = position
	front_scene = get_parent()

func _on_mouse_entered() -> void:
	hovering = true

func _on_mouse_exited() -> void:
	hovering = false

func _physics_process(delta: float) -> void:
	time += delta
	if hovering and Input.is_action_just_pressed("click_on_coworker"):
		emit_signal("on_click")
	
	if visible and should_move:
		position.x += 150 * delta
		position.y = 150 -((sin(time * 16) + 1) / 2) * 128

	if front_scene.on_phone and can_jumpscare:
		Globals.game_over = true
		emit_signal("on_game_over", "jim")
	

func _on_walk_end() -> void:
	should_move = false
	var front_scene: FrontScene = get_parent()
	if front_scene.on_phone:
		Globals.game_over = true
		emit_signal("on_game_over", "jim")
		can_jumpscare = true
