extends Area2D

@export var gravitational_parameter: float = 100000.0 #G * M

func _physics_process(delta: float) -> void:
	for body in get_overlapping_bodies():

		if (body is RigidBody2D):
			var direction = global_position - body.global_position
			var r2 = max(direction.length_squared(), 100.0)
			var a = gravitational_parameter / r2 #GM/r^2
			var F = direction.normalized() * a * body.mass #Unit Vector pointing towards Planet * GM*m/r^2

			body.apply_central_force(F)
			print("Orbital Velocity = ", sqrt((gravitational_parameter)/direction.length()))
