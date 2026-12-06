extends ProgressBar

var HoldTime: float = 0.0
var HoldTime2: float = 0.0
signal PlannerProgramFiringUp(delta: float)
signal ExitingPlanner(delta: float)
var PlannerOpenHoldSuccessBool: bool = false
var PlannerExitHoldSuccessBool: bool = false
var PlannerOpenBool: bool = false
var CrashedBool: bool = false
@export var TextForCuriousPlayers: Label
@export var TextForCuriousPlayersActual: Label
@export var PlannerOpening_ExitingText: Label
@export var PlannerOpenText: RichTextLabel
@export var PlannerOpenAfterCrashText: Label
var CanStartThePlannerBool: bool = true
@export var PlannerSoundEffectPlayer: AudioStreamPlayer2D
var PlannerSoundEffectPlayBool: bool = false
var PlannerSoundEffectPlayedBool: bool = false

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	PlannerOpenAfterCrashText.hide()

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if (Input.is_action_pressed("OpenPlanner") and PlannerOpenBool == false and CanStartThePlannerBool == true):
		$".".show()
		HoldTime = HoldTime + delta
		PlannerOpening_ExitingText.show()
		PlannerOpening_ExitingText.text = "Opening Planner..."
		PlannerOpening_ExitingText.add_theme_color_override("font_color", Color(0.0, 0.718, 0.517, 1.0)) #Writing Color as Colour in this Function will be the death of me seriously lol
		value += delta * 100
		if (HoldTime >= 2.0):
			PlannerOpenHoldSuccessBool = true
			if (PlannerSoundEffectPlayedBool == false):
				PlannerSoundEffectPlayBool = true
			if (HoldTime >= 6.0):
				TextForCuriousPlayers.show()
				TextForCuriousPlayersActual.show()
	elif (Input.is_action_just_released("OpenPlanner") and PlannerOpenHoldSuccessBool == true):
		PlannerOpenBool = true
		PlannerOpening_ExitingText.hide()
		value = 0.0
		HoldTime = 0.0
		$".".hide()
		PlannerProgramFiringUp.emit(delta)
		PlannerOpenHoldSuccessBool = false
		PlannerSoundEffectPlayedBool = false
		
	elif (Input.is_action_pressed("ExitPlanner") and PlannerOpenBool == true):
		$".".show()
		PlannerOpening_ExitingText.show()
		PlannerOpening_ExitingText.text = "Exiting Planner..."
		PlannerOpening_ExitingText.add_theme_color_override("font_color", Color(0.99, 0.0, 0.226, 1.0))
		HoldTime2 = HoldTime2 + delta
		value += delta * 100
		if (HoldTime2 >= 2.0):
			PlannerExitHoldSuccessBool = true
			if (PlannerSoundEffectPlayedBool == false):
				PlannerSoundEffectPlayBool = true
			if (HoldTime2 >= 6.0):
				TextForCuriousPlayers.show()
				TextForCuriousPlayersActual.show()
	elif (Input.is_action_just_released("ExitPlanner") and PlannerExitHoldSuccessBool == true):
		PlannerOpenBool = false
		PlannerOpening_ExitingText.hide()
		print("Exiting Planner")
		ExitingPlanner.emit(delta)
		value = 0.0
		HoldTime2 = 0.0
		$".".hide()
		PlannerExitHoldSuccessBool = false
		PlannerSoundEffectPlayedBool = false

	else:
		TextForCuriousPlayers.hide()
		TextForCuriousPlayersActual.hide()
		PlannerOpening_ExitingText.hide()
		PlannerOpening_ExitingText.text = ""
		PlannerOpening_ExitingText.add_theme_color_override("font_color", Color(1.0, 1.0, 1.0, 1.0))
		$".".hide()
		value = 0.0
		HoldTime = 0.0
		
	if (PlannerOpenBool == true):
		PlannerOpenText.show()
	else:
		PlannerOpenText.hide()
		
	if (PlannerOpenBool == true and CrashedBool == true):
		PlannerOpenAfterCrashText.show()
	else:
		PlannerOpenAfterCrashText.hide()
		
	if (PlannerSoundEffectPlayBool == true):
		PlannerSoundEffectPlayer.play()
		PlannerSoundEffectPlayedBool = true
		PlannerSoundEffectPlayBool = false

func _on_planner_program_firing_up(delta: float) -> void:
	print("PlannerProgramEntered")


func _on_spacecraft_player_crashed() -> void:
	CrashedBool = true

func _on_moon_final_orbit_win_condition_cannot_start_planner() -> void:
	CanStartThePlannerBool = false


func _on_moon_final_orbit_win_condition_can_start_planner() -> void:
	CanStartThePlannerBool = true
