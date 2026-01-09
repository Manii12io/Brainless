extends StaticBody2D

var hp = 1
var main = null
var game_manger = null
var score_value = 0

@onready var launch_cooldown: Timer = $launch_cooldown
@onready var animated_sprite_2d: AnimatedSprite2D = $AnimatedSprite2D

func _ready() -> void:
	game_manger = get_node("/root/main/game_manger")

func _process(delta: float) -> void:
	if hp == 0:
		die()
	if hp < 0:
		die()

func die():
	game_manger.score = game_manger.score + score_value
	print(game_manger.score)
	queue_free()


func _on_area_2d_body_entered(body: CharacterBody2D) -> void:
	if body.has_method("is_ball"):
		die()


func _on_launch_body_entered(body: Node2D) -> void:
	if body.has_method("is_player"):
		body.launch()
		animated_sprite_2d.play("default")
	else:
		pass
