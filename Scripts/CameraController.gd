extends Camera2D

@export var MinCameraZoom: float = 0.1
@export var MaxCameraZoom: float = 8.0
@export var CameraZoomStep: float = 0.4
@export var ZoomSpeed: float = 0.02
@export var CameraPanSpeed: float = 200.0
var ZoomX: float = zoom.x
var ZoomY: float = zoom.y
var PosX: float = position.x
var PosY: float = position.y
var ZoomX_UIController = 1.0
var ZoomY_UIController = 1.0
@export var Spacecraft: RigidBody2D
var FollowPlayerBool: bool = false
var CameraReachedPlayerBool: bool = false
var CameraPanSpeedSlide: float = 2
#@export var MaxCamPanPosX: float = 400
#@export var MaxCamPanNegX: float = -400
#@export var MaxCamPanPosY: float = 400
#@export var MaxCamPanNegY: float = -400

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass
	#print("Is current camera: ", is_current())
	#print("Viewport camera: ", get_viewport().get_camera_2d())
	#print("Camera viewport: ", get_viewport())


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	var DirectionToThePlayer = (Spacecraft.global_position - global_position).normalized()
	var DistanceToThePlayer = (Spacecraft.global_position - global_position).length()
	if (Input.is_action_pressed("CameraZoomIn") and zoom.length() < MaxCameraZoom):
		ZoomX = ZoomX + (CameraZoomStep * ZoomSpeed)
		ZoomY = ZoomY + (CameraZoomStep * ZoomSpeed)
		ZoomX_UIController = ZoomX_UIController - (CameraZoomStep * ZoomSpeed)
		ZoomY_UIController = ZoomY_UIController - (CameraZoomStep * ZoomSpeed)
		zoom = Vector2(ZoomX, ZoomY)
		
	if (Input.is_action_pressed("CameraZoomOut") and zoom.length() > MinCameraZoom):
		ZoomX = ZoomX - (CameraZoomStep * ZoomSpeed)
		ZoomY = ZoomY - (CameraZoomStep * ZoomSpeed)
		ZoomX_UIController = ZoomX_UIController + (CameraZoomStep * ZoomSpeed)
		ZoomY_UIController = ZoomY_UIController + (CameraZoomStep * ZoomSpeed)
		zoom = Vector2(ZoomX, ZoomY)
		
	if (Input.is_action_pressed("CameraMoveUp")):
		PosY = PosY - (CameraPanSpeed * delta)/zoom.y
		position.y = PosY
	
	if (Input.is_action_pressed("CameraMoveDown")):
		PosY = PosY + (CameraPanSpeed * delta)/zoom.y
		position.y = PosY
		
	if (Input.is_action_pressed("CameraMoveLeft")):
		PosX = PosX - (CameraPanSpeed * delta)/zoom.x
		position.x = PosX
		
	if (Input.is_action_pressed("CameraMoveRight")):
		PosX = PosX + (CameraPanSpeed * delta)/zoom.x
		position.x = PosX
		
	if (Input.is_action_just_pressed("HomeTheCameraToThePlayer")):
		FollowPlayerBool = not FollowPlayerBool
	if (FollowPlayerBool == true):
		CameraReachedPlayerBool = false
		if (CameraReachedPlayerBool == false):
			var CameraPanSpeedSlide: float = max(DistanceToThePlayer/10, 8)
			global_position = global_position + CameraPanSpeedSlide * DirectionToThePlayer
		if (DistanceToThePlayer < 6):
			CameraReachedPlayerBool = true
			global_position = Spacecraft.global_position
			PosX = global_position.x
			PosY = global_position.y
		#if (DistanceToThePlayer > 6):
			#CameraReachedPlayerBool = false
		#global_position = Spacecraft.global_position
		
	Global.game_data["CameraCurrentZoom"] = Vector2(ZoomX_UIController, ZoomY_UIController)
		
	#var PanDirection = Input.get_vector("CameraMoveLeft", "CameraMoveRight", "CameraMoveUp", "CameraMoveDown")
	#position += (PanDirection * delta * CameraPanSpeed)/zoom
