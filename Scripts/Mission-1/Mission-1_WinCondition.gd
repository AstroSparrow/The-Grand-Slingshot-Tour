extends Area2D

var OrbitTimer: float = 0.0
var PlayerEnteredOrbitAreaBool: bool = false
@export var OrbitTimerProgressBar: ProgressBar
@export var OrbitTimerText: RichTextLabel
var TextTimerNumber: float = 0.0
var PlannerEnabledBool: bool = false
signal CannotStartPlanner()
signal CanStartPlanner()
@export var CannotStartThePlannerText: Label
var CrashedBool: bool = false
@export var WinSoundEffect: AudioStreamPlayer2D
var PlayWinSoundEffect: bool = false
var VictorySoundEffectAlreadyPlayed: bool = false
@export var MusicPlayer3: AudioStreamPlayer2D
var PlayingMusic3: bool = false

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	MusicPlayer3.play()
	PlayingMusic3 = true


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	
	if (PlayingMusic3 == false):
		MusicPlayer3.play()
		PlayingMusic3 = true
	
	CannotStartThePlannerText.hide()
	
	if (PlayWinSoundEffect == true):
		print("Playing Victory Sound! :D")
		WinSoundEffect.play(0.0)
		PlayWinSoundEffect = false
		VictorySoundEffectAlreadyPlayed = true
	
	if (PlayerEnteredOrbitAreaBool == true and PlannerEnabledBool == false and CrashedBool == false): #Code to check if the Player has Genuinely achieved the orbit or is just trying to fool the game
		OrbitTimer = OrbitTimer + delta
		OrbitTimerProgressBar.show()
		OrbitTimerText.show()
		CannotStartThePlannerText.hide()
		TextTimerNumber = snapped(OrbitTimer * 5, 1)
		if (Input.is_action_pressed("OpenPlanner")):
			CannotStartThePlannerText.show()
		if (OrbitTimer <= 5.0):
			OrbitTimerText.text = "Assessing Orbit... %s" % TextTimerNumber
		elif (OrbitTimer > 5.0 and OrbitTimer <= 10.0):
			OrbitTimerText.text = "[wave amp=20 connected=0] Assessing Orbit... %s [/wave]" % TextTimerNumber
		elif (OrbitTimer > 10.0 and OrbitTimer <= 15.0):
			OrbitTimerText.text = "[wave amp=30 connected=0] [rainbow val=0.8 freq=0.02 speed=20] Assessing Orbit... %s [/rainbow][/wave]" % TextTimerNumber
		elif (OrbitTimer > 15.0 and OrbitTimer < 20.0):
			OrbitTimerText.text = "[wave amp=40 connected=0] [rainbow val=1.0 freq=0.04 speed=20] Assessing Orbit... %s [/rainbow][/wave]" % TextTimerNumber
		elif (OrbitTimer > 19.9):
			OrbitTimerText.text = "[wave amp=40 connected=0] [rainbow val=1.0 freq=0.04 speed=20] Assessing Orbit... 100%! [/rainbow][/wave]"
			if (PlayWinSoundEffect == false and VictorySoundEffectAlreadyPlayed == false):
				PlayWinSoundEffect = true
		OrbitTimerProgressBar.value = OrbitTimer * 10
		if (OrbitTimer > 22.0): #The Actual Win Condition!
			Engine.time_scale = 1.0
			get_tree().change_scene_to_file("res://Scenes/WinScreen.tscn")
	else:
		OrbitTimerText.hide()
		OrbitTimerText.text = ""
		OrbitTimerProgressBar.hide()
		OrbitTimer = 0.0
		
	if (PlayerEnteredOrbitAreaBool == true):
		CannotStartPlanner.emit()
	else:
		CanStartPlanner.emit()

func _on_body_entered(body: RigidBody2D) -> void:
	print("The Spacecraft has entered the Specified region!")
	PlayerEnteredOrbitAreaBool = true


func _on_body_exited(body: Node2D) -> void:
	print("The Player has exited the Specified Region!")
	PlayerEnteredOrbitAreaBool = false
	
	
func _on_planner_controller_planner_program_firing_up(delta: float) -> void:
	PlannerEnabledBool = true


func _on_planner_controller_exiting_planner(delta: float) -> void:
	PlannerEnabledBool = false


func _on_moons_surface_body_entered(body: RigidBody2D) -> void: #Seriously?! The 'body' tag was Mentioning a Node2D and not a Rigidbody2D, So it was always saying crashing and thus not using the Win logic........ How did it even get changed anyways? Oof man lmao
	CrashedBool = true


func _on_music_player_3_finished() -> void:
	PlayingMusic3 = false
