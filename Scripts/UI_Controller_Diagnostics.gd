extends CanvasLayer

@onready var HUD_UI = get_node("../HUD")

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	print("HUD Follow: ", HUD_UI.follow_viewport_enabled)
	print("HUD Custom Viewport: ", HUD_UI.custom_viewport)


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	scale = Global.game_data["CameraCurrentZoom"]
	if (Input.is_action_pressed("CameraMoveUp")):
		print("Viewport Transformed by: ", get_viewport().get_canvas_transform())
		print("HUD Final Transform Position: ", HUD_UI.get_final_transform())
		
