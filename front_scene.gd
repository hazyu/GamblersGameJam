extends Node2D
class_name FrontScene

signal on_jumpscare(name: String)

var jim_stat = 0
var jim_active = true

var brenda_stat = 0
var brenda_active = true

var mike_stat = 0
var mike_active = true

var on_phone = false

@onready var jim: Jim = $Jim
@onready var brenda: Brenda = $Brenda
@onready var mike: Mike = $Mike

func _ready() -> void:
	jim_stat = 0
	brenda_stat = 0
	on_phone = false

func _process(_delta: float) -> void:
	if jim_stat >= 50 and not jim.visible and not Globals.game_over:
		jim.visible = true
		jim.animation_player.play("walk")
	
	if brenda_stat >= 50 and not brenda.visible and not Globals.game_over:
		brenda.visible = true
		brenda.animation_player.play("walk")
	
	if mike_active and not Globals.game_over:
		mike.position.y -= 0.25 * mike_stat
		mike.amount = mike_stat

func _on_jim_on_click() -> void:
	if jim_stat >= 50 and not on_phone and not Globals.game_over:
		jim_stat = 0
		jim.time = 0
		jim.visible = false
		jim.position = jim.starting_position
		jim.can_jumpscare = false
		jim.animation_player.play("RESET")

func _on_brenda_on_click() -> void:
	if brenda_stat >= 50 and not on_phone and not Globals.game_over:
		brenda_stat = 0
		brenda.visible = false
		brenda.time = 0
		brenda.position = brenda.starting_position
		brenda.animation_player.play("RESET")

func _on_mike_on_click() -> void:
	mike_stat = 0
	mike.position = mike.starting_position
	mike.amount = 0


func _on_game_over(name: String) -> void:
	emit_signal("on_jumpscare", name)


func _on_mike_on_game_over(name: String) -> void:
	_on_game_over(name)
