extends CharacterBody2D


const SPEED = 300.0
const JUMP_VELOCITY = -400.0

@export var fuel_limit = 20
var fuel_loaded = 0

func _physics_process(delta: float) -> void:
	var vertical_direction := Input.get_axis("ui_left", "ui_right")
	var horizontal_direction := Input.get_axis("ui_up", "ui_down")
	velocity.x = vertical_direction * SPEED
	velocity.y = horizontal_direction * SPEED
	if vertical_direction < 0:
		$movement.flip_h = true
	else:
		$movement.flip_h = false
	move_and_slide()
	animation()

func animation():
	if velocity.length() > 1:
		$movement.play("walk")
	
		
	else:
		$movement.play("idle")
