extends ParallaxBackground

@onready var sky: Sprite2D = get_node("Langit/Sprite2D")

const scroll_speed = 100

func _ready():
	sky.texture = load("res://assets/Sprite/FlappyAsset/background-" + str(randi_range(1, 2)) + ".png")

func _process(delta):
	scroll_offset.x -= scroll_speed * delta

func stop_moving() -> void:
	set_process(false)
