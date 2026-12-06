extends RigidBody3D


var vec = Vector3(0,0,0)

func _ready() -> void:
	print("wee")
	#DialogueManager.show_example_dialogue_balloon(load("res://dialogue/test1234.dialogue"), "start" )
	pass

func _process(delta: float):
	if Input.is_action_pressed("left"):
		print("left")
		self.apply_force(Vector3(-10,0,0), self.position)
		pass
	elif Input.is_action_pressed("ui_right"):
		self.apply_force(Vector3(10,0,0), self.position)
		print("right")
		pass
	
	if Input.is_action_just_pressed("Rotate_Clockwise"):
		$"../Cam_Anchor".transform.rotation = Vector3(0,-90,0)
