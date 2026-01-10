extends StaticBody2D

var is_in_starting_positions = true
var starting_pos = null
var hp = 1
var main = null
var game_manger = null
var score_value = 1

@onready var launch: Area2D = $launch
@onready var animated_sprite_2d: AnimatedSprite2D = $AnimatedSprite2D

func _ready() -> void:
	game_manger = get_node("/root/main/game_manger")
	starting_pos = global_position

func _process(delta: float) -> void:
	if hp == 0:
		die()
	if hp < 0:
		die()

func die():
	is_in_starting_positions = false
	game_manger.score = game_manger.score + score_value
	global_position.y += 100000
	global_position.x += 100000

func check_pos():
	if is_in_starting_positions == false:
		alive()
	else:
		pass

func alive():
	global_position = starting_pos
	game_manger.score = game_manger.score - score_value

func _on_area_2d_body_entered(body: CharacterBody2D) -> void:
	if body.has_method("is_ball"):
		die()


func _on_launch_body_entered(body: Node2D) -> void:
	if body.has_method("is_player"):
		body.launch()
		animated_sprite_2d.play("default")
	else:
		pass
