extends Node2D

@onready var front_scene: FrontScene = $FrontScene
@onready var camera_2d: Camera2D = $Camera2D
@onready var money_label: Label = $CanvasLayer/Control/MoneyLabel
@onready var hands_container: Control = $CanvasLayer/Control/HandsContainer
@onready var crt: ColorRect = $CanvasLayer/CRT

func _ready() -> void:
	Globals.goal = Globals.level * 500
	crt.visible = Globals.crt
	
	
func _physics_process(delta: float) -> void:
	var diff = get_global_mouse_position() / 3
	camera_2d.offset = Vector2(diff.x, 0)
	
	money_label.text = "$" + str(Globals.money)

func _on_action_timer_timeout() -> void:
	randomize()
	
	# get active coworkers
	var jim = int(front_scene.jim_active) << 0
	var brenda = int(front_scene.brenda_active) << 1
	var mike = int(front_scene.mike_active) << 2
	
	var coworkers = jim | brenda | mike
	if coworkers == 0: return
	
	var choice = randi_range(1, coworkers)
	print(choice)
	
	if (choice & jim):
		front_scene.jim_stat += 5
	
	if (choice & brenda):
		front_scene.brenda_stat += 25
	
	if (choice & mike):
		front_scene.mike_stat += 5


func _on_camera_toggle_mouse_entered() -> void:
	hands_container.visible = not hands_container.visible
	front_scene.on_phone = hands_container.visible
