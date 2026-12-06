extends Control

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if (Input.is_action_just_pressed("RetryMission")):
		Global.game_data.erase("Radius") #Figured out that not having this line was causing a Bug where in the Next retry the Spacecraft wont achieve orbit as it gets the wrong radius value from the last run
		Global.game_data.erase("OrbitalTrails-NumberOfPoints")
		get_tree().change_scene_to_file("res://Scenes/Missions/Mission - 1 (Earth - Moon).tscn")
