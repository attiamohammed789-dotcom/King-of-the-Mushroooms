extends Area2D

export (int) var score_value := 1  # قيمة النقاط اللي تضيفها

func _on_Area2D_body_entered(body):
	if body.name == "player":
		body.add_score(score_value)  # استدعاء الدالة من اللاعب
		queue_free()  # حذف العنصر بعد جمعه
