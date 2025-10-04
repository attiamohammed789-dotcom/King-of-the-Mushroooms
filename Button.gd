


extends Control

func _ready():
	$Button.connect("pressed", self, "_on_StartButton_pressed")

	





func _on_Button_pressed():
	get_tree().change_scene("res://Button.gd") 
	pass # Replace with function body.
