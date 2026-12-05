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
var CrashedBool: bool = false
@export var PlayerTryingToBreakTheGameText: Label
var ZoomIntoTheSpacecraftBool: bool = false
@export var PlayerFollowerCamera: Camera2D
#@export var MaxCamPanPosX: float = 400
#@export var MaxCamPanNegX: float = -400
#@export var MaxCamPanPosY: float = 400
#@export var MaxCamPanNegY: float = -400

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	CrashedBool = false
	PlayerTryingToBreakTheGameText.hide()
	#print("Is current camera: ", is_current())
	#print("Viewport camera: ", get_viewport().get_camera_2d())
	#print("Camera viewport: ", get_viewport())


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	var DirectionToThePlayer = (Spacecraft.global_position - global_position).normalized()
	var DistanceToThePlayer = (Spacecraft.global_position - global_position).length()
	
	if ((Input.is_action_pressed("CameraZoomIn") and zoom.length() < MaxCameraZoom) and CrashedBool == false):
		ZoomX = ZoomX + (CameraZoomStep * ZoomSpeed)
		ZoomY = ZoomY + (CameraZoomStep * ZoomSpeed)
		ZoomX_UIController = ZoomX_UIController - (CameraZoomStep * ZoomSpeed)
		ZoomY_UIController = ZoomY_UIController - (CameraZoomStep * ZoomSpeed)
		zoom = Vector2(ZoomX, ZoomY)
		
	if ((Input.is_action_pressed("CameraZoomOut") and zoom.length() > MinCameraZoom) and CrashedBool == false):
		ZoomX = ZoomX - (CameraZoomStep * ZoomSpeed)
		ZoomY = ZoomY - (CameraZoomStep * ZoomSpeed)
		ZoomX_UIController = ZoomX_UIController + (CameraZoomStep * ZoomSpeed)
		ZoomY_UIController = ZoomY_UIController + (CameraZoomStep * ZoomSpeed)
		zoom = Vector2(ZoomX, ZoomY)
		
	if (Input.is_action_pressed("CameraMoveUp") and CrashedBool == false):
		PosY = PosY - (CameraPanSpeed * delta)/zoom.y
		position.y = PosY
	
	if (Input.is_action_pressed("CameraMoveDown") and CrashedBool == false):
		PosY = PosY + (CameraPanSpeed * delta)/zoom.y
		position.y = PosY
		
	if (Input.is_action_pressed("CameraMoveLeft") and CrashedBool == false):
		PosX = PosX - (CameraPanSpeed * delta)/zoom.x
		position.x = PosX
		
	if (Input.is_action_pressed("CameraMoveRight") and CrashedBool == false):
		PosX = PosX + (CameraPanSpeed * delta)/zoom.x
		position.x = PosX
		
	if (Input.is_action_just_pressed("HomeTheCameraToThePlayer") and CrashedBool == false):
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
	if (CrashedBool == true and zoom.length() > MinCameraZoom):
		ZoomX = ZoomX - (CameraZoomStep * ZoomSpeed)
		ZoomY = ZoomY - (CameraZoomStep * ZoomSpeed)
		zoom = Vector2(ZoomX, ZoomY)
	
	if (CrashedBool == false and Input.is_action_just_pressed("ZoomIntoTheSpacecraft")):
		ZoomIntoTheSpacecraftBool = not ZoomIntoTheSpacecraftBool
		
	if (ZoomIntoTheSpacecraftBool == true):
		$".".enabled = false
		PlayerFollowerCamera.enabled = true
	else:
		PlayerFollowerCamera.enabled = false
		$".".enabled = true
	
	#An Absolutely massive If condition for when Players wanna be Naughty!
	if ((Input.is_action_just_pressed("Thrust") or Input.is_action_just_pressed("RotateLeft") or Input.is_action_just_pressed("RotateRight") or Input.is_action_just_pressed("CameraMoveDown") or Input.is_action_just_pressed("CameraMoveLeft") or Input.is_action_just_pressed("CameraMoveRight") or Input.is_action_just_pressed("CameraMoveUp") or Input.is_action_just_pressed("CameraZoomIn") or Input.is_action_just_pressed("CameraZoomOut") or Input.is_action_just_pressed("HomeTheCameraToThePlayer") or Input.is_action_just_pressed("ShowPathPrediction") or Input.is_action_just_pressed("SetRotationPrograde") or Input.is_action_just_pressed("SetRotationRetrograde") or Input.is_action_just_pressed("SetRotationRadialIn") or Input.is_action_just_pressed("SetRotationRadialOut")) and CrashedBool == true):
		Global.game_data["PlayerTryingToBreakTheGame"] = Global.game_data["PlayerTryingToBreakTheGame"] + 1
		PlayerTryingToBreakTheGameText.show()
		
	Global.game_data["CameraCurrentZoom"] = Vector2(ZoomX_UIController, ZoomY_UIController)
	#var PanDirection = Input.get_vector("CameraMoveLeft", "CameraMoveRight", "CameraMoveUp", "CameraMoveDown")
	#position += (PanDirection * delta * CameraPanSpeed)/zoom

	if (Global.game_data["PlayerTryingToBreakTheGame"] > 60.0):
		var CurrentSceneName = get_tree().current_scene.scene_file_path
		Global.game_data["LevelBeforePunishment"] = CurrentSceneName
		get_tree().change_scene_to_file("res://Scenes/That's It! (PlayerBreakingTheGamePunishment).tscn")

func _on_spacecraft_player_crashed() -> void:
	CrashedBool = true
