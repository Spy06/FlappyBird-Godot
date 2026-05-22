extends Node2D

@onready var bg: = get_node("Background")
@onready var lantai: = get_node("Lantai")
@onready var player: = get_node("Area2D")
@onready var gameover: = get_node("HUD/GameOver")
@onready var score: = get_node("HUD/ScoreUI")
@onready var bgm: = $bgm
@onready var spawn_pipe_timer: Timer = get_node("PipeSpawner/SpawnTimer")

func _ready():
	bgm.play()
	gameover.hide()
	score.show()

func _on_gameover():
	spawn_pipe_timer.stop()
	player.player_move(false)
	get_tree().call_group("pipa", "stop_moving")
	get_tree().call_group("lantai", "stop_moving")
	bg.stop_moving()
	bgm.stop()
	gameover.show()
	score.hide()
	await get_tree().create_timer(2.0).timeout
	get_tree().quit()
