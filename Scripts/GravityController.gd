extends Area2D

func _physics_process(delta: float) -> void:
	for body in get_overlapping_bodies():
		if (body is RigidBody2D):
			var direction = global_position - body.global_position
			var r2 = max(direction.length_squared(), 100)
			var a = Global.game_data["GravityParam"] / r2 #GM/r^2
			'print("GM/r^2 = ", a)'
			var F = direction.normalized() * a * body.mass #Unit Vector pointing towards Planet * GM*m/r^2
			body.apply_central_force(F)
			#print("Testing...")
			Global.game_data["Radius"] = direction.length()
			Global.game_data["PlanetUnitVector"] = direction.normalized()
			Global.game_data["VectorToTheGravitySource"] = direction
			#print("Area2D Says: ", position)
			#print("Gravity Says Radius = ", direction.length())
			#print("Gravity Says Gravity = ", Global.game_data["GravityParam"])
			#print("Gravity Says: ", sqrt(Global.game_data["GravityParam"]/direction.length()))
