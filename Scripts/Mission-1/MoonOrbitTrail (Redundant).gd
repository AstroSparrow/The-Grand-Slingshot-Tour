extends Node2D

var OrbitRadius: float = 2000.0
@export var Segments: int = 200
@onready var OrbitLine: Line2D = $Line2D

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	if (Global.game_data["Mission-1_MoonOrbitRadius"] is float):
		OrbitRadius = Global.game_data["Mission-1_MoonOrbitRadius"]
	OrbitLine.clear_points()
	
	for i in  range(Segments + 1):
		var angle = TAU * float(i) / Segments
		
		var point = Vector2(
			cos(angle),
			sin(angle)
		) * OrbitRadius
	
		OrbitLine.add_point(point)

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
