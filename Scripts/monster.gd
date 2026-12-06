extends MeshInstance2D

enum State { ROAM, CHASE }
var current_state: State = State.ROAM

func _process(delta: float) -> void:
	match current_state:
		State.ROAM:
			_state_idle()
		State.CHASE:
			_state_Chase()

func _state_idle():
	visible = false
	pass
	
func _state_Chase():
	visible = true
	
	pass
