extends Control

var WaitTimer: float = 0.0
@export var MissionText: RichTextLabel
@export var BestOfLuckText: RichTextLabel
@export var TransmissionText: RichTextLabel

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	MissionText.hide()
	BestOfLuckText.hide()
	TransmissionText.hide()

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	WaitTimer = WaitTimer + delta
	if (WaitTimer > 1.0 and WaitTimer < 1.2):
		TransmissionText.show()
		TransmissionText.text = "[shake] [color=red] [u][INCOMING URGENT TRANSMISSION]:[/u] [/color]"

	if (WaitTimer > 2.0 and WaitTimer < 2.2):
		TransmissionText.show()
		TransmissionText.text = "[shake] [color=red] [u][INCOMING URGENT TRANSMISSION]:[/u] [/color]
   [color=yellow] THE 'UESC' MISSION CONTROL [/color] [/shake]"

	if (WaitTimer > 4.0 and WaitTimer < 4.2):
		MissionText.show()
		MissionText.text = "Hello Operator!"
		
	if (WaitTimer > 5.2 and WaitTimer  < 5.4):
		MissionText.show()
		MissionText.text = "Hello Operator!
So, For your very first Mission:"
		
	if (WaitTimer > 7.0 and WaitTimer < 7.2):
		MissionText.show()
		MissionText.text = "Hello Operator!
So, For your very first Mission:

You will be [color=yellow]Granted control of our [u]State-of-the-art[/u] Spacecraft[/color] after our Rockets have Placed it into a [u]Stable Low Earth Orbit [/u]"
	if (WaitTimer > 14.0 and WaitTimer < 14.2):
		MissionText.show()
		MissionText.text = "Hello Operator!
So, For your very first Mission:

You will be [color=yellow]Granted control of our [u]State-of-the-art[/u] Spacecraft[/color] after our Rockets have Placed it into a [u]Stable Low Earth Orbit [/u]

[color=green] Your Goal is pretty simple!: [/color]"

	if (WaitTimer > 16.0 and WaitTimer < 16.2):
		MissionText.show()
		MissionText.text = "Hello Operator!
So, For your very first Mission:

You will be [color=yellow]Granted control of our [u]State-of-the-art [/u]Spacecraft[/color] after our Rockets have Placed it into a [u]Stable Low Earth Orbit [/u]

[color=green] Your Goal is pretty simple!: [/color]
[u]You have to Achieve a Stable Orbit around the Moon[/u]"

	if (WaitTimer > 20.0 and WaitTimer < 20.2):
		MissionText.show()
		BestOfLuckText.show()
		
	if (Input.is_action_just_pressed("OpenPlanner")):
		get_tree().change_scene_to_file("res://Scenes/Missions/Mission - 1 (Earth - Moon).tscn")
