extends Area2D

func _physics_process(delta: float) -> void:
	for body in get_overlapping_bodies():
		if (body is RigidBody2D and body != get_parent()):
			var direction = global_position - body.global_position
			print("Direction Vector = ", direction)
			var r2 = direction.length_squared()
			print("Radius Squared = ", r2)
			var a = Global.game_data["GravityParam"] / r2 #GM/r^2
			'print("GM/r^2 = ", a)'
			print("Acceleration = ", a)
			var F = direction.normalized() * a * body.mass
			print("Force = ", F) #Unit Vector pointing towards Planet * GM*m/r^2
			body.apply_central_force(F)
			Global.game_data["Radius"] = direction.length()
			#print("Testing...")
			#Global.game_data["Planetary_Radius"] = direction.length()
			#Global.game_data["Planetary_PlanetUnitVector"] = direction.normalized()
			#print("Gravity Says Radius = ", direction.length())
			#print("Gravity Says Gravity = ", Global.game_data["GravityParam"])
			#print("Gravity Says: ", sqrt(Global.game_data["GravityParam"]/direction.length()))
