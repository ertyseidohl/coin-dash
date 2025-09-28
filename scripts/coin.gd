extends Area2D

var screensize = Vector2.ZERO;

func _ready() -> void:
	$ShimmerTimer.start(1)

func _process(delta: float) -> void:
	position.y = $Floating.y
	
func set_spawn() -> void:
	position = Vector2(randi_range(0, screensize.x), randi_range(0, screensize.y))
	$Floating.orig_y = position.y

func pickup() -> void:
	$CollisionShape2D.set_deferred("disabled", true)
	var tw = create_tween().set_parallel(true).set_trans(Tween.TRANS_QUAD)
	tw.tween_property(self, "scale", scale * 3, 0.3)
	tw.tween_property(self, "modulate:a", 0.0, 0.3)
	await tw.finished
	queue_free()

func _on_shimmer_timer_timeout() -> void:
	$AnimatedSprite2D.frame = 0
	$AnimatedSprite2D.play()

func _on_area_entered(area: Area2D) -> void:
	if area.is_in_group("obstacles"):
		set_spawn()
		
