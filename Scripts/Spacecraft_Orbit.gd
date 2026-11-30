extends RigidBody2D
var OrbitalVelocity = 0
var PhysicsWorks = true
'var i = 0
var GravityParam = 2000000.0
@export var planet: Node2D'
#var Radius = Global.game_data["Radius"]
# Called when the node enters the scene tree for the first time.

func _physics_process(delta: float) -> void:
	if (Global.game_data.has("Radius") == true and PhysicsWorks == true):
		'var direction = planet.global_position - global_position
		var r2 = max(direction.length_squared(), 100.0)
		var a = Global.game_data["GravityParam"] / r2'
		var Radius = Global.game_data["Radius"]
		var OrbitalVelocity = sqrt(Global.game_data["GravityParam"]/Radius)
		#print("Spacecraft says: ", sqrt(Global.game_data["GravityParam"]/Radius))
		#print(Global.game_data["PlanetUnitVector"])
		#print(Global.game_data["PlanetUnitVector"].orthogonal())
		var PlanetUnitVectorPerpendicular = Global.game_data["PlanetUnitVector"].orthogonal()
		'print("Orbital Velocity = ", OrbitalVelocity)'
		var InitialVel = Vector2(PlanetUnitVectorPerpendicular * OrbitalVelocity)
		linear_velocity = InitialVel
		'print("Initial Velocity Vector = ", linear_velocity)
		print("InitialVelocity Magnitude = ", InitialVel.length())'
		#print("Distance = ", Radius)
		'i = i + 1
		if (i == 200):'
		PhysicsWorks = false

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	#print(Global.game_data["Radius"])
	pass
