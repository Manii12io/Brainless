extends StaticBody2D

var hp = 1
var main = null
var game_manger = null
var score_value = 0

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
	game_manger.give_dj()


func _on_area_2d_body_entered(body: CharacterBody2D) -> void:
	if body.has_method("is_ball"):
		die()
		print("death")
