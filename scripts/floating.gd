extends Node

@export var bounce_amount = 5
@export var bounce_speed = 3

var time = randf_range(0, PI)
var orig_y = 0
var offset_y = 0

var y = 0

func _process(delta: float) -> void:
	time += delta * bounce_speed
	offset_y = sin(time) * bounce_amount
	y = orig_y + offset_y
