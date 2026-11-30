extends Node2D
@export var OrbitRadius: float = 3000.0
@export var OrbitSpeed: float = 0.2

var OrbitAngle: float = 0.0

func _physics_process(delta: float) -> void:
	OrbitAngle += OrbitSpeed * delta
	
	position = Vector2(
		cos(OrbitAngle),
		sin(OrbitAngle)
	) * OrbitRadius

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
