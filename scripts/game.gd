extends Node2D


var score_1 = 0
var score_2 = 0

@onready var ball = $Ball
@onready var score_label_1 = $Control/Score_1
@onready var score_label_2 = $Control/Score_2
@onready var score_sound = $ScoreSound


func _ready():
	ball.out_of_bounds.connect(_on_ball_out_of_bounds)
	
	new_game()

func new_game():
	score_1 = 0
	score_2 = 0
	

func update_score_display():
	score_label_1.text = str(score_1)
	score_label_2.text = str(score_2)
	

func _on_ball_out_of_bounds():
	if ball.position.x > get_viewport_rect().size.x:
		score_1 += 1
	else:
		score_2 += 1
	score_sound.play()
	update_score_display()
