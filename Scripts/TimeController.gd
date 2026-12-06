extends Node2D

var SimulationSpeed: float = 1.0
@export var TimeSpeedChangeStep: float = 0.5

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	Engine.time_scale = 1.0


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if (Input.is_action_just_pressed("TimeSpeedUp")):
		if (SimulationSpeed >= 4.0):
			TimeSpeedChangeStep = 1.0
		elif (SimulationSpeed < 0.5):
			TimeSpeedChangeStep = 0.25
		else:
			TimeSpeedChangeStep = 0.5
		SimulationSpeed = min(SimulationSpeed + TimeSpeedChangeStep, 12.0)
	if (Input.is_action_just_pressed("TimeSlowDown")):
		if (SimulationSpeed < 0.5):
			TimeSpeedChangeStep = 0.25
		else:
			TimeSpeedChangeStep = 0.5
		SimulationSpeed = max(SimulationSpeed - TimeSpeedChangeStep, 0.25)
	if (Input.is_action_just_pressed("TimeSpeedReset")):
		SimulationSpeed = 1.0
		
	if (SimulationSpeed == 1.0):
		$HUD/TimeWarpText.hide()
	elif (SimulationSpeed > 1.0):
		$HUD/TimeWarpText.show()
		#$HUD/TimeWarpText.add_theme_color_override("font_color", Color("#66ff00"))
		$HUD/TimeWarpText.text = "[color='#66ff00'] [wave amp=40 connected=0] Time Warping! >> %s [/wave] [/color]" % SimulationSpeed
	elif (SimulationSpeed < 1.0):
		$HUD/TimeWarpText.show()
		#$HUD/TimeWarpText.add_theme_color_override("font_color", Color("#ff2222"))
		$HUD/TimeWarpText.text = "[color='#ff2222'] [wave amp=40 connected=0] Time Warping! << %s [/wave] [/color]" % SimulationSpeed
	else:
		$HUD/TimeWarpText.hide()
		$HUD/TimeWarpText.text = ""
		#$HUD/TimeWarpText.add_theme_color_override("font_color", Color("#ffffff"))
	
	Engine.time_scale = SimulationSpeed
