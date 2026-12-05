extends Label

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	$".".hide()
	$".".add_theme_color_override("font_color", Color("#ffffff"))
	$".".text = ""

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	var FuelRemainAmount = Global.game_data["RemainingFuel-Mission1"]
	if (FuelRemainAmount > 100.0):
		$".".hide()
		$".".text = ""
		$".".add_theme_color_override("font_color", Color("#ffffff"))
	elif (FuelRemainAmount < 100.0 and FuelRemainAmount > 0.0):
		$".".show()
		$".".text = "Warning, Low Fuel! 
Use with Caution"
		$".".add_theme_color_override("font_color", Color("ffde21"))
	elif (FuelRemainAmount <= 0.0):
		$".".show()
		$".".text = "No Fuel Remaining...
Unable to move"
		$".".add_theme_color_override("font_color", Color("#ee4b2b"))
