extends Area2D

export (String, FILE, "res://level2.tscn") var next_level  # اختيار مشهد من الـ Inspector

func _on_Area2D_body_entered(body):
	if body.name == "Player":  # اتأكد إن اللي دخل هو اللاعب
		if next_level != "":
			get_tree().change_scene(next_level)
