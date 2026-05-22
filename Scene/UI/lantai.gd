extends Node2D

@export var speed := 150.0
@export var move_range := 350.0

var start_x := 0.0

@onready var ground1 = $ground1
@onready var ground2 = $ground2

const WIDTH = 336

func _ready():
	start_x = ground1.position.x
	ground1.position = Vector2(start_x, ground1.position.y)
	ground2.position = Vector2(start_x + WIDTH, ground2.position.y)

func _process(delta):
	var move = -speed * delta 
	ground1.position.x += move
	ground2.position.x += move

	if ground1.position.x <= start_x - move_range:
		_reset_ground()

func _reset_ground():
	ground1.position.x = start_x
	ground2.position.x = start_x + WIDTH

func stop_moving() -> void:
	set_process(false)
