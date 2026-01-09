extends Node2D

var score = 0
var player_platform = Node
var player = Node
var label = Node
var ball = Node
var label_3 = false
var label_2 = false
var label_1 = false
var label_invisable = false
var annoinyg_ass_wall = Node

@onready var timer: Timer = $Timer

func _ready() -> void:
	ball = get_node("/root/main/ball")
	player_platform = get_node("/root/main/platfor_no_death")
	player = get_node("/root/main/charcter")
	label = get_node("/root/main/text")
	start()
	count_down()
	annoinyg_ass_wall = get_node("/root/main/walls/wall4")

func event_1():
	player.switch()
	player_platform.switch()
	annoinyg_ass_wall.queue_free()

func give_dj():
	player.has_dj = true

func respawn():
	player.global_position = player.starting_position

func start():
	player.dj = false
	player.is_in_control = false
	player_platform.is_in_control = true

func count_down():
	if label_3 == false:
		label.set_text("3")
		label_3 = true
	else:
		if label_2 == false:
			label.set_text("2")
			label_2 = true
		else:
			if label_1 == false:
				label.set_text("1")
				label_1 = true
			else:
				if label_invisable == false:
					label.visible = false
					label.set_text("victory!")
					ball.start_moveing()
				else:
					pass

func give_dash():
	player.has_dash = true


func _on_timer_timeout() -> void:
	count_down()
