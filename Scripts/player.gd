extends RigidBody3D


var vec = Vector3(0,0,0)
var Speed = 30
var Rotation_angle = deg_to_rad(90)


func _ready() -> void:

	print("wee")
	#DialogueManager.show_example_dialogue_balloon(load("res://dialogue/test1234.dialogue"), "start" )
	pass

func _process(delta: float):
	#$MeshInstance3D.look_at(Vector3(0,0,$"../Cam_Anchor/Camera3D".rotation.z))
	#look_at($"../Cam_Anchor/Camera3D".transform.position)
	_Movement()




func _Movement():
	if Input.is_action_pressed("left"):
		print("left")
		self.apply_force(Vector3(-Speed,0,0), self.position)
		pass
	elif Input.is_action_pressed("right"):
		self.apply_force(Vector3(Speed,0,0), self.position)
		print("right")
		pass
	elif Input.is_action_pressed("Forward"):
		self.apply_force(Vector3(0,0,-Speed), self.position)
		print("forward")
	elif Input.is_action_pressed("Backward"):
		self.apply_force(Vector3(0,0,Speed), self.position)
		print("right")
	if Input.is_action_just_pressed("Rotate_Clockwise"):
		$"../Cam_Anchor".rotate_y(Rotation_angle)
		print($"../Cam_Anchor".rotation)
	if Input.is_action_just_pressed("Rotate_CounterClockwise"):
		$"../Cam_Anchor".rotate_y(Rotation_angle)
		print($"../Cam_Anchor".rotation)


func _on_area_3d_area_entered(area: Area3D) -> void:
	print(area.name)
