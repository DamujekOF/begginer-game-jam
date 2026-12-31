class_name Player extends CharacterBody2D

@export var SPEED: float = 120.0
@onready var sprite: AnimatedSprite2D = $Sprite

func _physics_process(_delta: float) -> void:
	player_movement()
	
	move_and_slide()

func player_movement() -> void:
	var direction: Vector2 = Input.get_vector("left", "right", "up", "down")
	animation(direction)
	velocity = SPEED * direction.sign()
	

func animation(dir: Vector2):
	var x = dir.x
	var y = dir.y
	if x < 0:
		sprite.play("walk_left")
		print("left")
	elif x > 0:
		sprite.play("walk_right")
	
	elif y > 0:
		sprite.play("walk_down")
	elif y < 0:
		sprite.play("walk_up")
	else:
		sprite.stop()
	
