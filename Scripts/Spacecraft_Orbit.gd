extends RigidBody2D
var OrbitalVelocity = 0
#var Radius = Global.game_data["Radius"]
# Called when the node enters the scene tree for the first time.
func _physics_process(delta: float) -> void:
	if (Global.game_data.has("Radius") == true):
		var Radius = Global.game_data["Radius"]
		var OrbitalVelocity = sqrt(Global.game_data["GravityParam"]/Radius)
		#print("Spacecraft says: ", sqrt(Global.game_data["GravityParam"]/Radius))
		#print(Global.game_data["PlanetUnitVector"])
		#print(Global.game_data["PlanetUnitVector"].orthogonal())
		var PlanetUnitVectorPerpendicular = Global.game_data["PlanetUnitVector"].orthogonal()
		linear_velocity = Vector2(PlanetUnitVectorPerpendicular * OrbitalVelocity)

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
