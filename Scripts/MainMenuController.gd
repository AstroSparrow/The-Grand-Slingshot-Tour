extends Sprite2D

var Colors = [
	Color.GREEN,
	Color.CYAN,
	Color.BLUE,
	Color.MAGENTA,
	Color.VIOLET
]

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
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
	pass


func _on_play_mission_button_pressed() -> void:
	get_tree().change_scene_to_file("res://Scenes/Missions/Mission-1_ObjectiveExplainer.tscn")


func _on_play_tutorials_button_pressed() -> void:
	pass # Replace with function body.
