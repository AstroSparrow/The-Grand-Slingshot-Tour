extends ProgressBar

var HoldTime: float = 0.0
var HoldTime2: float = 0.0
signal PlannerProgramFiringUp(delta: float)
signal ExitingPlanner(delta: float)
var PlannerOpenHoldSuccessBool: bool = false
var PlannerExitHoldSuccessBool: bool = false
var PlannerOpenBool: bool = false
@export var PlannerOpening_ExitingText: Label

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if (Input.is_action_pressed("OpenPlanner") and PlannerOpenBool == false):
		$".".show()
		HoldTime = HoldTime + delta
		PlannerOpening_ExitingText.show()
		PlannerOpening_ExitingText.text = "Opening Planner..."
		PlannerOpening_ExitingText.add_theme_color_override("font_color", Color(0.0, 0.718, 0.517, 1.0)) #Writing Color as Colour in this Function will be the death of me seriously lol
		value = HoldTime
		if (HoldTime >= 4.0):
			PlannerOpenHoldSuccessBool = true
			#Make sure to add a 'Please release the Planner key' text or smth
	elif (Input.is_action_just_released("OpenPlanner") and PlannerOpenHoldSuccessBool == true):
		PlannerOpenBool = true
		PlannerOpening_ExitingText.hide()
		value = 0.0
		$".".hide()
		PlannerProgramFiringUp.emit(delta)
		PlannerOpenHoldSuccessBool = false
		
	elif (Input.is_action_pressed("ExitPlanner") and PlannerOpenBool == true):
		$".".show()
		PlannerOpening_ExitingText.show()
		PlannerOpening_ExitingText.text = "Exiting Planner..."
		PlannerOpening_ExitingText.add_theme_color_override("font_color", Color(0.99, 0.0, 0.226, 1.0))
		HoldTime2 = HoldTime2 + delta
		value = HoldTime2
		if (HoldTime2 >= 4.0):
			PlannerExitHoldSuccessBool = true
			#Make sure to add a 'Please release the Planner key' text or smth
	elif (Input.is_action_just_released("ExitPlanner") and PlannerExitHoldSuccessBool == true):
		PlannerOpenBool = false
		PlannerOpening_ExitingText.hide()
		print("Exiting Planner")
		ExitingPlanner.emit(delta)
		value = 0.0
		$".".hide()
		PlannerExitHoldSuccessBool = false

	else:
		PlannerOpening_ExitingText.hide()
		PlannerOpening_ExitingText.text = ""
		PlannerOpening_ExitingText.add_theme_color_override("font_color", Color(1.0, 1.0, 1.0, 1.0))
		$".".hide()
		value = 0.0
		HoldTime = 0.0

func _on_planner_program_firing_up(delta: float) -> void:
	print("PlannerProgramEntered")
