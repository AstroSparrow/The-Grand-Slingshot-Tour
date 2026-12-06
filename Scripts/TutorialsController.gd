extends Control

@export var ClickSoundEffect: AudioStreamPlayer2D
var BackButtonBool: bool = false
var SoundEffectDoneBool: bool = false

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if (BackButtonBool == true):
		if (SoundEffectDoneBool == true):
			SoundEffectDoneBool = false
			BackButtonBool = false
			get_tree().change_scene_to_file("res://Scenes/MainMenu.tscn")


func _on_back_button_pressed() -> void:
	BackButtonBool = true
	ClickSoundEffect.play()


func _on_camera_controls_pressed() -> void:
	ClickSoundEffect.play()


func _on_click_sound_effect_finished() -> void:
	SoundEffectDoneBool = true
