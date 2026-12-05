extends Node2D

var SceneTime: float = 0.0

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	#SceneTime += delta
	#if (SceneTime >= 8.0):
		#get_tree().change_scene_to_file("res://Scenes/Missions/Moon.tscn")
	#Old timer code (Before i knew Timer Nodes exist lol)
	pass

func _on_timer_timeout() -> void:
	get_tree().change_scene_to_file("res://Scenes/Missions/Mission - 1 (Moon).tscn")
