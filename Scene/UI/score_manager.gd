extends Node

var score = 0

@onready var digits = [
	$"../HUD/ScoreUI/digit1",
	$"../HUD/ScoreUI/digit2",
	$"../HUD/ScoreUI/digit3"
]

var number_textures = []

func _ready():
	for i in range(10):
		number_textures.append(
			load("res://assets/Sprite/FlappyAsset/%d.png" % i)
		)
	update_score_display()

func add_score():
	score += 1
	$Point.play()
	update_score_display()

func update_score_display():
	var score_str = str(score).pad_zeros(3)

	for i in range(3):
		var digit = int(score_str[i])
		digits[i].texture = number_textures[digit]
