extends Line2D

#var PreviousPos: Vector2 = Vector2.ZERO
#var Moon_Radius: float =  0.0 

# Called when the node enters the scene tree for the first time.
func _ready():
	'''
	top_level = true
	global_transform = Transform2D.IDENTITY
	clear_points()
	var Moon = get_parent().texture
	Moon_Radius = Moon.get_size().x / 2.0
	PreviousPos = get_parent().global_position
	'''
	pass

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float):
	'''
	var CurrentPos = get_parent().global_position
	var DirectionVector = (CurrentPos - PreviousPos).normalized()
	var TrailPos = CurrentPos - PreviousPos * DirectionVector
	'''
	add_point(to_local(get_parent().global_position))
	if (points.size() > 4000):
		remove_point(0)
	#Global.game_data["OrbitalTrails-NumberOfPoints"] = points.size()
	#PreviousPos = CurrentPos
