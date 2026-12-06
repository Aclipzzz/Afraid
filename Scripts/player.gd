extends RigidBody2D


func _ready() -> void:
	#DialogueManager.show_example_dialogue_balloon(load("res://dialogue/test1234.dialogue"), "start" )
	pass

func _process(delta: float) -> void:
	if Input.is_action_just_pressed("ui_left"):
		pass
	elif Input.is_action_just_pressed("ui_right"):
		pass
	elif Input.is_action_just_pressed("ui_up"):
		pass
