extends StaticBody2D

var OrbitalVelocity: float = 0.0
var ApplyOrbitalVelocity: bool = true
@export var OrbitalRadius: float = 200.0
var InitialSpacecraftPosition: Vector2 = Vector2(-180, 90)
@export var Spacecraft: RigidBody2D

@export var MusicPlayer2: AudioStreamPlayer2D
var PlayingMusic2: bool = false

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	MusicPlayer2.play()
	PlayingMusic2 = true
	Spacecraft.global_position = InitialSpacecraftPosition
	ApplyOrbitalVelocity = true


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if (PlayingMusic2 == false):
		MusicPlayer2.play()
		PlayingMusic2 = true

func _physics_process(delta: float) -> void:
	if (Global.game_data.has("Radius") == true and ApplyOrbitalVelocity == true):
		var Radius = Global.game_data["Radius"]
		var OrbitalVelocity = sqrt(Global.game_data["GravityParam"]/Radius)
		var PlanetUnitVectorPerpendicular = Global.game_data["PlanetUnitVector"].orthogonal()
		var InitialVelocity = Vector2(PlanetUnitVectorPerpendicular * OrbitalVelocity)
		Spacecraft.linear_velocity = InitialVelocity
		ApplyOrbitalVelocity = false


func _on_music_player_2_finished() -> void:
	PlayingMusic2 = false
