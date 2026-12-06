extends Sprite2D

var AudioPlayerFinishedBool: bool = false
var MissionsButtonBool: bool = false
var TutorialsButtonBool: bool = false

@export var ClickSoundEffect: AudioStreamPlayer2D
@export var MusicPlayer1: AudioStreamPlayer2D
#@export var MusicPlayer2: AudioStreamPlayer2D
#@export var MusicPlayer3: AudioStreamPlayer2D
var PlayingMusic1: bool = false
#var PlayingMusic2: bool = false
#var PlayingMusic3: bool = false


var Colors = [
	Color.GREEN,
	Color.CYAN,
	Color.BLUE,
	Color.MAGENTA,
	Color.VIOLET
]

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	PlayingMusic1 = true
	MusicPlayer1.play()
	AudioPlayerFinishedBool = false
	var ColorTween = create_tween().set_loops()

	for i in range(Colors.size()):
		ColorTween.tween_property(
			self,
			"modulate",
			Colors[i],
			4.0
		).set_trans(Tween.TRANS_SINE).set_ease(Tween.EASE_IN_OUT)

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	
	if (PlayingMusic1 == false):
		MusicPlayer1.play()
		PlayingMusic1 = true
	
	if (MissionsButtonBool == true):
		if (AudioPlayerFinishedBool == true):
			MissionsButtonBool = false
			AudioPlayerFinishedBool = false
			get_tree().change_scene_to_file("res://Scenes/Missions/Mission-1_ObjectiveExplainer.tscn")
	elif (TutorialsButtonBool == true):
		if (AudioPlayerFinishedBool == true):
			TutorialsButtonBool = false
			AudioPlayerFinishedBool = false
			get_tree().change_scene_to_file("res://Scenes/TutorialsSelector.tscn")

func _on_play_mission_button_pressed() -> void:
	MissionsButtonBool = true
	ClickSoundEffect.play()

func _on_play_tutorials_button_pressed() -> void:
	TutorialsButtonBool = true
	ClickSoundEffect.play()

func _on_click_sound_effect_finished() -> void:
	AudioPlayerFinishedBool = true


func _on_music_player_1_finished() -> void:
	PlayingMusic1 = false
