extends Node2D

@export var CameraMoveSpeed: float = 0.02
var x: float  = global_position.x
var y: float = global_position.y

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if (Input.is_action_pressed("CameraMoveUp")):
		y = y - CameraMoveSpeed
		position = position + Vector2(0, y)
		
	if (Input.is_action_pressed("CameraMoveDown")):
		y = y + CameraMoveSpeed
		position = position - Vector2(0, y)
		
	if (Input.is_action_pressed("CameraMoveLeft")):
		x = x - CameraMoveSpeed
		position = position + Vector2(x, 0)
		
	if (Input.is_action_pressed("CameraMoveRight")):
		x = x + CameraMoveSpeed
		position = position + Vector2(x, 0)
