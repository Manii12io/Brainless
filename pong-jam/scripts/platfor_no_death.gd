extends StaticBody2D

var control_speed = 150
var direction = 1
var up_speed = 200
var max_hight = null
var maxed = false
var currnet_hight = null
var max_down = false
var maxed_down = 1
var is_in_control = true
var is_ball = false

func _ready() -> void:
	currnet_hight = global_position.y
	max_hight = global_position.y -30
	maxed_down = global_position.y

func switch():
	if is_in_control == false:
		is_in_control = true
		print("1")
	else:
		pass
	
	if is_in_control == true:
		is_in_control = false
		print("2")
	else:
		pass

func _process(delta: float) -> void:
	
	if Input.is_action_pressed("down") and max_down == false and is_in_control == true:
		position.y += up_speed * delta
	
	if Input.is_action_pressed("move_left") and is_in_control == true:
		direction = 1
		position.x += control_speed * delta * direction
	
	if Input.is_action_pressed("move_right") and is_in_control == true:
		direction = -1
		position.x += control_speed * delta * direction
	
	if Input.is_action_pressed("move_up") and maxed == false and is_in_control == true:
		position.y -= up_speed * delta
	
	if global_position.y < max_hight:
		maxed = true
	
	if global_position.y > max_hight:
		maxed = false
	
	if global_position.y > maxed_down:
		max_down = true
	
	if global_position.y < maxed_down:
		max_down = false
	
	
	
	
