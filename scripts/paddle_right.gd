extends CharacterBody2D

const SPEED = 400.0
func _process(delta: float) -> void:
	var direction = 0.0
	if Input.is_action_pressed("Player2_up"):
		direction -=1
	if Input.is_action_pressed("Player2_down"):
		direction +=1
	
	velocity.y = direction * SPEED
	move_and_slide()
