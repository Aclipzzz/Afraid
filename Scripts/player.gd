extends RigidBody3D


var vec = Vector3(0,0,0)

func _ready() -> void:
	print("wee")
	#DialogueManager.show_example_dialogue_balloon(load("res://dialogue/test1234.dialogue"), "start" )
	pass

func _process(delta: float):
	#$MeshInstance3D.look_at(Vector3(0,0,$"../Cam_Anchor/Camera3D".rotation.z))
	#look_at($"../Cam_Anchor/Camera3D".transform.position)
	if Input.is_action_pressed("left"):
		print("left")
		self.apply_force(Vector3(-10,0,0), self.position)
		pass
	elif Input.is_action_pressed("ui_right"):
		self.apply_force(Vector3(10,0,0), self.position)
		print("right")
		pass
	if Input.is_action_just_pressed("Rotate_Clockwise"):
		$"../Cam_Anchor".rotate_y(-1.5708)
		print($"../Cam_Anchor".rotation)
	if Input.is_action_just_pressed("Rotate_CounterClockwise"):
		$"../Cam_Anchor".rotate_y(1.5708)
		print($"../Cam_Anchor".rotation)
