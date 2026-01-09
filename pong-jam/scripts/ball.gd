extends CharacterBody2D

var move = false
var speed = 125
var collision = null

func _ready() -> void:
	velocity = Vector2(-200, -200).normalized() * speed
	velocity.y = 100

func _physics_process(delta: float) -> void:
	if move == true:
		collision = move_and_collide(velocity * delta)
	
	if collision:
		velocity = velocity.bounce(collision.get_normal())

func start_moveing():
	move = true

func is_ball():
	pass
