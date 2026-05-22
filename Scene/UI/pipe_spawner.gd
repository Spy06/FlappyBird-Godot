extends Node2D

@onready var spawn_timer = $SpawnTimer

var pipe_scene = preload("res://Scene/UI/pipa.tscn")
func _ready():
	randomize()
	spawn_timer.timeout.connect(spawn_pipe)

func spawn_pipe():
	var pipe = pipe_scene.instantiate()
	pipe.position.x = 400
	pipe.position.y = randi_range(-150, 150)
	add_child(pipe)
