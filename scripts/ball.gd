extends CharacterBody2D

signal out_of_bounds

@export var speed = 500
@onready var ball_hit = $BallHitSound

func start():
	position = get_viewport_rect().size / 2
	var direction_x = 1.0 if randf() > 0.5 else -1.0 
	var direction_y = randf_range(-0.5, 0.5)
	velocity = Vector2(direction_x, direction_y).normalized() * speed

func _ready():
	start()

func _physics_process(delta):
	if position.x < 0 or position.x > get_viewport_rect().size.x:
		out_of_bounds.emit()
		start()
	
		
	var collision = move_and_collide(velocity * delta)
	if collision:
		velocity = velocity.bounce(collision.get_normal())
		ball_hit.play()
