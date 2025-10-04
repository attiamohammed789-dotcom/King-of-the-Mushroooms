extends KinematicBody2D

export (int) var speed := 200
export (int) var jump_force := -400
export (int) var gravity := 900

var velocity := Vector2.ZERO
var score := 0

# 🟢 أضف هذا السطر هنا — بعد المتغيرات مباشرة
onready var score_label = get_node("../Label")

func _physics_process(delta):
	velocity.y += gravity * delta

	velocity.x = 0
	if Input.is_action_pressed("ui_right"):
		velocity.x = speed
		$sprite.flip_h = true
	elif Input.is_action_pressed("ui_left"):
		velocity.x = -speed
		$sprite.flip_h = false

	if Input.is_action_just_pressed("ui_up") and is_on_floor():
		velocity.y = jump_force

	velocity = move_and_slide(velocity, Vector2.UP)


func add_score(amount):
	score += amount
	_update_score_label()


func _update_score_label():
	if score_label:
		score_label.text = "Score: " + str(score)
	else:
		print("⚠️ لم يتم العثور على الـ Label!")
