extends Node2D

const SPEED = 150

@onready var top_sprite = $atas/Sprite2D
@onready var bottom_sprite = $bawah/Sprite2D

var pipe_colors = [
	load("res://assets/Sprite/FlappyAsset/pipe-green.png"),
	load("res://assets/Sprite/FlappyAsset/pipe-red.png")
]

func _ready():
	randomize()
	var random_texture = pipe_colors[randi() % pipe_colors.size()]
	top_sprite.texture = random_texture
	bottom_sprite.texture = random_texture

func _process(delta):
	position.x -= SPEED * delta
	if position.x < -400:
		queue_free()

func stop_moving() -> void:
	set_process(false)
