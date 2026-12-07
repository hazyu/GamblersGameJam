extends Node2D
class_name FrontScene

var jim_stat = 0
var jim_active = true

var brenda_stat = 0
var brenda_active = false

var mike_stat = 0
var mike_active = false

var game_end = false
var won = false

@onready var jim: Jim = $Jim

func _ready() -> void:
	jim_stat = 0

func _process(_delta: float) -> void:
	if jim_stat >= 50 and not jim.visible:
		jim.visible = true
		jim.animation_player.play("walk")

func _on_jim_on_click() -> void:
	if jim_stat >= 50 and not game_end:
		jim_stat = 0
		jim.visible = false
		jim.position = jim.starting_position
		jim.animation_player.play("RESET")
