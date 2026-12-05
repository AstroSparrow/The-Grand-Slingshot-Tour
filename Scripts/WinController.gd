extends Control

@export var VictoryText: RichTextLabel
var WaitTimer: float = 0.0

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	VictoryText.hide()
	VictoryText.text = ""
	Engine.time_scale = 1.0


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	WaitTimer = WaitTimer + delta
	if (WaitTimer > 1.0 and WaitTimer < 1.2):
		VictoryText.show()
		VictoryText.text = "[wave connected=0] [color=lightblue] Hello there Player! [/color] [/wave]"
	if (WaitTimer > 3.0 and WaitTimer < 3.2):
		VictoryText.show()
		VictoryText.text = "[wave connected=0] [color=lightblue] Hello there Player! [/color] [/wave]

[color=orange] You have Successfully Completed all of the currently Availible Missions in the game [/color]"
	if (WaitTimer > 6.0 and WaitTimer < 6.2):
		VictoryText.show()
		VictoryText.text = "[wave connected=0] [color=lightblue] Hello there Player! [/color] [/wave]

[color=orange] You have Successfully Completed all of the currently Availible Missions in the game [/color]

I am still actively Developing the Game and it's Story"
	if (WaitTimer > 8.0 and WaitTimer < 8.2):
		VictoryText.show()
		VictoryText.text = "[wave connected=0] [color=lightblue] Hello there Player! [/color] [/wave]

[color=orange] You have Successfully Completed all of the currently Availible Missions in the game [/color]

I am still actively Developing the Game and it's Story
So, It won't be long before you get to play some more :)


"
	if (WaitTimer > 10.0 and WaitTimer < 10.2):
		VictoryText.show()
		VictoryText.text = "[wave connected=0] [color=lightblue] Hello there Player! [/color] [/wave]

[color=orange] You have Successfully Completed all of the currently Availible Missions in the game [/color]

I am still actively Developing the Game and it's Story
So, It won't be long before you get to play some more :)


[color=lightgreen] Thanks a lot for Playing! [/color]
[rainbow freq=0.2]"
	if (WaitTimer > 12.0):
		VictoryText.show()
		VictoryText.text = "[wave connected=0] [color=lightblue] Hello there Player! [/color] [/wave]

[color=orange] You have Successfully Completed all of the currently Availible Missions in the game [/color]

I am still actively Developing the Game and it's Story
So, It won't be long before you get to play some more :)


[color=lightgreen] Thanks a lot for Playing! [/color]
[rainbow freq=0.2] Cya soon! :D [/rainbow]"
