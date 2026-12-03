extends ProgressBar

var HoldTime: float = 0.0

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if (Input.is_action_pressed("OpenPlanner")):
		$".".show()
		HoldTime = HoldTime + delta
		value = HoldTime
		if (HoldTime > 4.0):
			pass #Switch to the Planner
	else:
		$".".hide()
		value = 0.0
		HoldTime = 0.0
