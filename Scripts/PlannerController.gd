extends Node2D

var PlannerActiveBool: bool = false
var PlannerPoints: int = 0
var PlannerInputHoldTimeRecieveBool: bool = false
var PreviousPoint: int = 0
@export var PlannerPointsScale: float = 0.04
var PlannerPointsDict: Dictionary = {}
var ClearPoints: bool = false
var SpacecraftRecievedInputBool: bool = false
var CurrentPointsCreated: int = 0

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if (PlannerActiveBool == true and ClearPoints == true): #OH MY GOD?! IT WORKS?! I now just need to make it so that it does that when another planner if spun up
		for i in range(1, PlannerPoints + 1, 1):
			if (len(PlannerPointsDict) > 1): #Clearing/Removing the pld Planner Nodes after a new planner has been started
				PlannerPointsDict["PlannerPointNode%s" % i].queue_free()
				PlannerPointsDict["PlannerPointNodeText%s" % i].queue_free()
		PlannerPointsDict.clear()
		PlannerPoints = 0
		Global.game_data["CurrentPlannerPoints"] = PlannerPoints
		ClearPoints = false

	PlannerPoints = Global.game_data["CurrentPlannerPoints"] #Fetching the Points from the Global Dict, Sourced by TheSpacecraftController
	
	if (PlannerActiveBool == true and SpacecraftRecievedInputBool == true): #Logic to make the Planner Points to inform the Player when they Fired and in Which Direction and For how Long in the Planner to reach their Desired Goal
		for i in range(1, PlannerPoints + 1, 1):
			var PlannerPointPosition = Global.planner_data["Planner:Point%s-Position" % i]
			var PlannerPointOrientation = Global.planner_data["Planner:Point%s-Orientation" % i] - 90 #This is a big brain move by me cause the Arrow.png is Rotated -90 in the Image, So i am Rotating it +90 to make it follow the Crafts Global Rotation exactly and not Perpendicular to it! (And i did this before i noticed the bug too, From the get go!)
			#print("Making the Planner Points", i)													  #Apparently not that much of a Big brain move lol, I did +90 before and it offset the Arrows to a difference of 180 between the Spacecraft and the Arrow lol
			if (PlannerInputHoldTimeRecieveBool == true and i > PreviousPoint): #Some code to not let the next Logic run before the ThrustTime is recieved by Global + A security variable stopping the loop from "Overloading the CPU"
				#print("Creating the Sprite2D!")
				var PlannerPointThrustTime = Global.planner_data["Planner:Point%s-ThrustTime" % i]
				var PlannerPointThrustTimeRoundedOff = snapped(PlannerPointThrustTime, 0.01) #Rounding off the Thrust time to 2 Decimal Places. I don't think the Player can achieve the Accuracy that the Non-Roundedoff time will show lol
				PlannerPointsDict["PlannerPointNode" + str(i)] = Sprite2D.new() #Adding the new Sprites and Text Labels for the Planner nodes to the Scene tree with this Massive Code Block
				PlannerPointsDict["PlannerPointNode%s" % i].texture = preload("res://Assets/Images/Arrow.png")
				PlannerPointsDict["PlannerPointNode%s" % i].set_global_position(PlannerPointPosition)
				PlannerPointsDict["PlannerPointNode%s" % i].set_global_rotation_degrees(PlannerPointOrientation)
				PlannerPointsDict["PlannerPointNode%s" % i].name = "PlannerTrajectoryPoint-%s" % i
				PlannerPointsDict["PlannerPointNode%s" % i].scale = Vector2(PlannerPointsScale, PlannerPointsScale)
				PlannerPointsDict["PlannerPointNode%s" % i].z_index = 2
				PlannerPointsDict["PlannerPointNodeText" + str(i)] = Label.new()
				PlannerPointsDict["PlannerPointNodeText%s" % i].text = "(Thrust for: " + str(PlannerPointThrustTimeRoundedOff) + " Seconds)"
				PlannerPointsDict["PlannerPointNodeText%s" % i].set_global_position(PlannerPointPosition)
				PlannerPointsDict["PlannerPointNodeText%s" % i].show()
				PlannerPointsDict["PlannerPointNodeText%s" % i].z_index = 4
				PlannerPointsDict["PlannerPointNodeText%s" % i].add_theme_font_size_override("font_size", 14)
				PlannerPointsDict["PlannerPointNodeText%s" % i].add_theme_font_override("font", load("res://Assets/ShantellSans-Bold.ttf"))
				
				add_child(PlannerPointsDict["PlannerPointNodeText%s" % i])
				add_child(PlannerPointsDict["PlannerPointNode%s" % i])
				PreviousPoint = PlannerPoints
				PlannerInputHoldTimeRecieveBool = false
				ClearPoints = false
				CurrentPointsCreated = CurrentPointsCreated + 1
				

func _on_planner_controller_planner_program_firing_up(delta: float) -> void:
	PlannerActiveBool = true
	ClearPoints = true
	Global.planner_data.clear()
	Global.game_data["CurrentPlannerPoints"] = 0
	PreviousPoint = 0 #IT WAS THIS THING ENTIRELY!!!!!!!!!!!!!!!!! Not resetting this Variable was the only logical flaw that was Crashing the Program and not letting the Dictionary/Planner work correctly.... Literal one line of code/One reset of a Variable was the only thing Choking the For loop above!!!!!!! Yikes lmao, Software Development am i right?

func _on_spacecraft_planner_point_input_time_entered_global() -> void:
	PlannerInputHoldTimeRecieveBool = true

func _on_planner_controller_exiting_planner(delta: float) -> void:
	PlannerActiveBool = false

func _on_spacecraft_spacecraft_recieved_input() -> void:
	SpacecraftRecievedInputBool = true
