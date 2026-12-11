extends Node2D
class_name GameScene

@onready var front_scene: FrontScene = $FrontScene
@onready var camera_2d: Camera2D = $Camera2D
@onready var money_label: Label = $CanvasLayer/Control/MoneyLabel
@onready var hands_container: Control = $CanvasLayer/Control/HandsContainer
@onready var crt: ColorRect = $CanvasLayer/CRT
@onready var animation_player: AnimationPlayer = $AnimationPlayer

@export_category("game over")
@export_group("jim")
@export var jim_head: TextureRect
@export var jim_right_hand: TextureRect
@export var jim_left_hand: TextureRect

var should_jim_shake = true
var t = 0

func _ready() -> void:
	Globals.goal = Globals.level * 500
	Globals.game_over = false
	crt.visible = Globals.crt
	should_jim_shake = false
	t = 0
	animation_player.play("RESET")

func _process(delta: float) -> void:
	if Input.is_action_just_pressed("toggle_phone") and not Globals.game_over:
		hands_container.visible = not hands_container.visible
		front_scene.on_phone = hands_container.visible
	
	t += delta
	
	front_scene.mike_stat += 0.25 * delta
	money_label.text = "$" + str(Globals.money)

	if should_jim_shake:
		jim_head.rotation_degrees = sin(t * 64) * 4

	
func _physics_process(delta: float) -> void:
	if not hands_container.visible and not Globals.game_over:
		var diff = get_global_mouse_position() / 3
		camera_2d.offset = Vector2(diff.x, 0)

func _on_action_timer_timeout() -> void:
	if Globals.game_over: return
	
	randomize()
	
	# get active coworkers
	var jim = int(front_scene.jim_active) << 0
	var brenda = int(front_scene.brenda_active) << 1
	
	var coworkers = jim | brenda
	if coworkers == 0: return
	
	var choice = randi_range(1, coworkers)
	
	if (choice & jim):
		front_scene.jim_stat += 0
	
	if (choice & brenda):
		front_scene.brenda_stat += 0

func _on_jim_game_over():
	should_jim_shake = true


func _on_front_scene_on_jumpscare(name: String) -> void:
	if name == "jim":
		front_scene.jim.visible = false
		animation_player.play("jim_jumpscare")
	elif name == "mike":
		front_scene.mike.visible = false
		animation_player.play("mike_jumpscare")

func _reset_game():
	get_tree().reload_current_scene()
