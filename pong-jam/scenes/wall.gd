extends StaticBody2D

var starting_pos = null

func _ready() -> void:
	starting_pos = global_position
	add_to_group("walls")

func disapper():
	position.y = 100000
	position.x = 100000

func reapper():
	global_position = starting_pos
