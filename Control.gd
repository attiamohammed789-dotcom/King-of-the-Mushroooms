extends Control

func _ready():
	$Button.connect("pressed", self, "_on_StartButton_pressed")

	


func _on_start_Button_pressed():
	get_tree().change_scene("res://choose_levell.tscn") 
	pass # Replace with function body.
	
