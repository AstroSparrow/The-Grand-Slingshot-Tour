extends Node2D

@export var PlayerSpacecraft: RigidBody2D
@export var PlayerOrbitalTrail: Line2D


func _enter_tree() -> void:
	var SpacecraftEnterDirection: Vector2 = Global.game_data["Mission1:MoonEnterDirection"]
	var SpacecraftEnterVelocity: Vector2 = Global.game_data["Mission1:MoonEnterVelocity"]
	var SpacecraftEnterOrientation: float = Global.game_data["Mission1:MoonEnterOrientation"]
	var SpacecraftEnterAngularVelocity: float = Global.game_data["Mission1:MoonEnterAngular"]
	var SpacecraftEnterRemainingFuel: float = Global.game_data["Mission1:MoonEnterRemainingFuel"]
	
	print("Moon (Coordinates): ", SpacecraftEnterDirection)
	print("Moon (Velocity): ", SpacecraftEnterVelocity)
	print("Moon (Orientation): ", SpacecraftEnterOrientation)
	print("Moon (Angular): ", SpacecraftEnterAngularVelocity)
	
	PlayerSpacecraft.global_position = SpacecraftEnterDirection * 2000
	PlayerSpacecraft.linear_velocity = SpacecraftEnterVelocity
	PlayerSpacecraft.angular_velocity = SpacecraftEnterAngularVelocity
	PlayerSpacecraft.global_rotation = SpacecraftEnterOrientation
	PlayerSpacecraft.RemainingFuel = SpacecraftEnterRemainingFuel

	PlayerOrbitalTrail.global_position = PlayerSpacecraft.global_position

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
