extends CharacterBody2D

var life = 3
var last_checkpoint: Vector2
var playing_land = false
var landed = true
var dash_is_on_cooldown = false
var last_direction = 0
var dash_range = 2500
var starting_position = null
var change = false
const is_ball = false
var speed = 120
var jump_velocity = -250
var dj_velocity = -24
var in_air = true
var dj = false
var direction = null
var grvity = -5
var jumped = false
var has_dash = true
var has_dj = false
var is_in_control = false
var dashing = false
#dj = double jump

@onready var animated_sprite_2d_2: AnimatedSprite2D = $AnimatedSprite2D2
@onready var sprite_2d: Sprite2D = $Sprite2D
@onready var timer: Timer = $Timer
@onready var cooldown_dash: Timer = $cooldown_dash
@onready var animated_sprite_2d: AnimatedSprite2D = $AnimatedSprite2D
@onready var ray_cast_2d: RayCast2D = $RayCast2D
@onready var delay: Timer = $delay
@onready var delay_2: Timer = $delay_2

func _ready() -> void:
	last_checkpoint = global_position

func switch():
	
	if is_in_control == true:
		is_in_control = false
	
	if is_in_control == false:
		is_in_control = true
#		print(is_in_control)
	

func launch():
	velocity.y = -400

func is_player():
	pass

func respawn():
	global_position = last_checkpoint
	if life == 3:
		life = 2
		animated_sprite_2d_2.play("2 hp")
	else:
		if life == 2:
			life = 1
			animated_sprite_2d_2.play("1 hp")
		else:
			if life == 1:
				get_tree().reload_current_scene()

func _physics_process(delta: float) -> void:
	# Add the gravity.
	if not is_on_floor():
	#	velocity += delta * grvity
		velocity += get_gravity() * delta
	
	if life == 3:
		animated_sprite_2d_2.play("3 hp")
	
	if life == 2:
		animated_sprite_2d_2.play("2 hp")
	
	if life == 1:
		animated_sprite_2d_2.play("1 hp")
	
	if change == false:
		direction = 0
	
	if direction == 0:
		velocity.x = 0
	
	if Input.is_action_just_pressed("dash") and dash_is_on_cooldown == false:
		if has_dash == true:
			dash_is_on_cooldown = true
			cooldown_dash.start()
			dashing = true
			velocity.x = dash_range * last_direction
			timer.start()
#			print("dash")
	
	# Handle jump.
	if Input.is_action_just_pressed("jump") and is_on_floor() and is_in_control == true:
		velocity.y = jump_velocity
	
	if Input.is_action_just_pressed("jump") and dj == false and has_dj == true and is_in_control == true:
		velocity.y = jump_velocity
		dj = true
	
	if is_on_floor():
		dj = false 
		jumped = false
	
	if is_in_control == true:
		if Input.is_action_pressed("move_left") and dashing == false:
			change = true
			direction = 1
			last_direction = 1
			velocity.x = direction * speed
			animated_sprite_2d.play("walk")
		else:
			change = false
	
	if is_in_control == true:
		if Input.is_action_pressed("move_right") and dashing == false:
			change = true
			direction = -1
			last_direction = -1
			velocity.x = direction * speed
			animated_sprite_2d.play("walk")
		else:
			change = false
	
	if direction == 0 and playing_land == false:
		animated_sprite_2d.play("idle")
	
	if last_direction == 1:
		animated_sprite_2d.flip_h = true
		pass
	else:
		animated_sprite_2d.flip_h = false
		pass
	
	#if direction:
#	velocity.x = direction * speed
	#else:
	#	velocity.x = move_toward(velocity.x, 0, speed)
		 
	
	if is_on_floor():
		in_air = false
	
	if ray_cast_2d.is_colliding() and landed == false:
		landed = true
		delay.start()
	
	if not is_on_floor():
		landed = false
	
	if not is_on_floor() and not ray_cast_2d.is_colliding():
		animated_sprite_2d.play("jump")
	
	move_and_slide()


func _on_timer_timeout() -> void:
	dashing = false


func _on_cooldown_dash_timeout() -> void:
	dash_is_on_cooldown = false


func _on_delay_timeout() -> void:
	playing_land = true
	animated_sprite_2d.play("land")
	delay_2.start()


func _on_delay_2_timeout() -> void:
	playing_land = false
