extends Camera2D

#region SIGNALS DECLARATIONS
#endregion

#region VARIABLES

#region REFERENCES
#endregion


#region OTHER
@export var move_speed: float = 70.0
@export var zoom_amount: float = 0.2
#endregion

#endregion

#region READY & PROCESS FUNCTIONS
func _process(delta):
	_move(delta)
	_zoom(delta)	
#endregion

#region SIGNALS FUNCTIONS
#endregion

#region OTHER FUNCTIONS
func _move(delta):
	var input = Input.get_vector("cam_left", "cam_right", "cam_up", "cam_down")
	var zoom_mod = 6.0 - zoom.x
	
	global_position += input * delta * move_speed * zoom_mod

func _zoom(delta):
	var z = zoom.x
	
	if Input.is_action_just_released("cam_zoom_in"):
		z += zoom_amount
	elif Input.is_action_just_released("cam_zoom_out"):
		z -= zoom_amount
	
	z = clamp(z, 1.0, 5.0)
	
	zoom.x = z
	zoom.y = z
#endregion
