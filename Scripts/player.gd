extends RigidBody3D


var vec = Vector3(0,0,0)

func _ready() -> void:
	#DialogueManager.show_example_dialogue_balloon(load("res://dialogue/test1234.dialogue"), "start" )
	pass

func _process(delta: float) -> void:
	if Input.is_action_pressed("ui_left"):
		self.apply_force(Vector3(10,0,0), self.position)
		print("left")
		pass
	elif Input.is_action_pressed("ui_right"):
		pass
	elif Input.is_action_pressed("ui_up"):
		pass
