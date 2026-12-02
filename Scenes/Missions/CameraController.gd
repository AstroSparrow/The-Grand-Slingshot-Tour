extends Camera2D

@export var MinCameraZoom: float = 0.2
@export var MaxCameraZoom: float = 8.0
@export var CameraZoomStep: float = 0.4
@export var ZoomSpeed: float = 0.02
var x: float = zoom.x
var y: float = zoom.y

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if (Input.is_action_pressed("CameraZoomIn") and zoom.length() < MaxCameraZoom):
		x = x + (CameraZoomStep * ZoomSpeed)
		y = y + (CameraZoomStep * ZoomSpeed)
		zoom = Vector2(x, y)
		
	if (Input.is_action_pressed("CameraZoomOut") and zoom.length() > MinCameraZoom):
		x = x - (CameraZoomStep * ZoomSpeed)
		y = y - (CameraZoomStep * ZoomSpeed)
		zoom = Vector2(x, y)
