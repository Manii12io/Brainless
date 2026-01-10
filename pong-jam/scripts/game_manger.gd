extends Node2D

var is_playing = false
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
	annoinyg_ass_wall = get_node("/root/main/walls/wall")

func event_1():
	player.switch()
	player_platform.switch()
	annoinyg_ass_wall.queue_free()

func _process(delta: float) -> void:
	
	if is_playing == true:
		get_tree().call_group("walls", "disapper")
	
	if is_playing == false:
		get_tree().call_group("walls", "reapper")

func give_dj():
	player.has_dj = true

func respawn():
	player.respawn()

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
					label_invisable = true
					label.visible = false
					label.set_text("victory!")
					ball.start_moveing()
				else:
					timer.stop()

func give_dash():
	player.has_dash = true


func _on_timer_timeout() -> void:
	count_down()
