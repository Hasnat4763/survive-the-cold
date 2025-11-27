extends Node2D

@export var heat_left = 1000
@export var start_cold = false
@export var game_running = false
signal game_end

func _ready() -> void:
	pass # Replace with function body.

func _process(delta: float) -> void:
	if game_running:
		if start_cold and heat_left > 0:
			heat_left -= delta
			heat_left = max(heat_left, 0)
		
		if heat_left <= 0 and start_cold:
			game_end.emit()
