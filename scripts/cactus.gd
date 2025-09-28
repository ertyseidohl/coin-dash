extends Area2D

var screensize = Vector2.ZERO
	
func set_spawn() -> void:
	var query = PhysicsShapeQueryParameters2D.new()
	query.collide_with_areas = true
	
	query.shape = RectangleShape2D.new()
	query.shape.size = $CollisionShape2D.shape.size
	query.transform.origin = Vector2(randi_range(0, screensize.x), randi_range(0, screensize.y))
			
	while get_world_2d().direct_space_state.intersect_shape(query, 1).size() > 0:
		print("Bonk")
		query = PhysicsShapeQueryParameters2D.new()
		query.collide_with_areas = true
		query.collide_with_bodies = true
		query.shape = RectangleShape2D.new()
		query.shape.size = $CollisionShape2D.shape.size
		query.transform.origin = Vector2(randi_range(0, screensize.x), randi_range(0, screensize.y))		
	
	position = query.transform.origin

	$CollisionShape2D.set_deferred("disabled", false)
