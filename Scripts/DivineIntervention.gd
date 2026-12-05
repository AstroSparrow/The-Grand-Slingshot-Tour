extends Control

@export var PunishmentText: RichTextLabel
@export var MercyText: RichTextLabel
@export var AnotherEdgeCaseText: RichTextLabel
var MercyBool: bool = false

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	MercyText.hide()
	AnotherEdgeCaseText.hide()
	PunishmentText.show()


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	Engine.time_scale = 1.0
	if (MercyBool == true):
		if (Input.is_action_just_pressed("RetryMission")):
			var PreviousScene = Global.game_data["LevelBeforePunishment"]
			Global.game_data["PlayerTryingToBreakTheGame"] = 0.0
			Global.game_data.erase("Radius")
			get_tree().change_scene_to_file(PreviousScene)

	if (Input.is_action_just_pressed("RetryMission") and MercyBool == false):
		AnotherEdgeCaseText.show()

func _on_mercy_timer_timeout() -> void:
	MercyBool = true
	MercyText.show()
	PunishmentText.hide()
	AnotherEdgeCaseText.hide()
