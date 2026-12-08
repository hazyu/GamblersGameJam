extends Node2D
class_name FrontScene

var jim_stat = 0
var jim_active = true

var brenda_stat = 0
var brenda_active = true

var mike_stat = 0
var mike_active = false

var game_end = false
var won = false
var on_phone = false

@onready var jim: Jim = $Jim
@onready var brenda: Brenda = $Brenda

func _ready() -> void:
	jim_stat = 0
	brenda_stat = 0

func _process(_delta: float) -> void:
	if jim_stat >= 50 and not jim.visible:
		jim.visible = true
		jim.animation_player.play("walk")
	
	if brenda_stat >= 50 and not brenda.visible:
		brenda.visible = true
		brenda.animation_player.play("walk")

func _on_jim_on_click() -> void:
	if jim_stat >= 50 and not game_end and not on_phone:
		jim_stat = 0
		jim.time = 0
		jim.visible = false
		jim.position = jim.starting_position
		jim.animation_player.play("RESET")

func _on_brenda_on_click() -> void:
	if brenda_stat >= 50 and not game_end and not on_phone:
		brenda_stat = 0
		brenda.visible = false
		brenda.time = 0
		brenda.position = brenda.starting_position
		brenda.animation_player.play("RESET")


func _on_brenda_game_over() -> void:
	game_end = true

func _on_jim_game_over() -> void:
	game_end = true
