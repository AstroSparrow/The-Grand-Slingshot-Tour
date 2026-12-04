extends Node2D

var PauseTime: float = 0.0

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func _on_planner_hold_timer_planner_program_firing_up(delta) -> void:
	var SpacecraftVelocity = Global.game_data["PlannerProgramEnter:SpacecraftLinearVelocity"]
	var SpacecraftOrientation = Global.game_data["PlannerProgramEnter:SpacecraftOrientation"]
	var SpacecraftRemainingFuel = Global.game_data["PlannerProgramEnter:SpacecraftRemainingFuel"]
	var SpacecraftAngularVelocity = Global.game_data["PlannerProgramEnter:SpacecraftAngularVelocity"]
	var SpacecraftPosition = Global.game_data["PlannerProgramEnter:SpacecraftPosition"]
	
