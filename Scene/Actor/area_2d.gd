extends Area2D

signal gameover

@onready var anim_sprite: AnimatedSprite2D = get_node("AnimatedSprite2D")
@onready var anim_player: AnimationPlayer = get_node("AnimationPlayer")
@onready var sound: AudioStreamPlayer2D = get_node("AudioStreamPlayer2D")

const JUMP_VELOCITY = -200.0
const rot_speed = 300.0

var velocity: Vector2 = Vector2.ZERO
var screen_touch = InputEventScreenTouch.new()

func _ready():
	gravity = 500
	show_player(true)  # Diubah menjadi true agar burung terlihat
	player_move(true)  # Diubah menjadi true agar burung merespons kode di _process
	random_bird()

func _on_area_entered(_area):
	if _area.name == "ScoreArea":
		get_parent().get_node("ScoreManager").add_score()
		_area.queue_free()
		return
	sound.stream = load("res://assets/Music/hit.ogg")
	sound.play()
	anim_sprite.stop()
	gameover.emit()

func _process(delta):
	# 1. Mengatur gaya tarik bumi (jatuh ke bawah)
	velocity.y += gravity * delta
	
	# 2. Mengatur rotasi burung (menukik/mendongak)
	if rotation_degrees <= 45.0 and velocity.y > 0:
		rotation_degrees += rot_speed * delta
	elif rotation_degrees >= -45.0:
		rotation_degrees -= rot_speed * delta
			
	# 3. Mendeteksi tekanan tombol "jump" (Spasi)
	if Input.is_action_just_pressed("jump") or screen_touch.is_pressed():
		velocity.y = JUMP_VELOCITY
		anim_sprite.play(anim_sprite.animation)
		sound.play()
		
	# 4. Menggerakkan posisi burung
	position += velocity * delta

func random_bird() -> void:
	var animations = anim_sprite.sprite_frames.get_animation_names()
	anim_sprite.animation = animations[randi() % animations.size()]

func show_player(value: bool) -> void:
	visible = value

func player_move(value: bool) -> void:
	set_process(value)

func ready_anim_play(value: bool) -> void:
	if value:
		anim_player.play("get_ready")
	else:
		anim_player.stop()
