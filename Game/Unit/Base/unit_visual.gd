extends Sprite2D

#region SIGNALS DECLARATIONS
#endregion

#region VARIABLES

#region REFERENCES
@onready var unit: Unit = get_parent()
#endregion


#region OTHER
var unit_pos_last_frame: Vector2
#endregion

#endregion

#region READY & PROCESS FUNCTIONS
func _ready():
	unit.OnTakeDamage.connect(_damage_flash)
	
func _process(delta):
	var time = Time.get_unix_time_from_system()
	var r = sin(time * 10) * 5
	
	if unit.global_position.distance_to(unit_pos_last_frame) == 0:
		r = 0
	
	rotation = deg_to_rad(r)
	
	var dir = unit.global_position.x - unit_pos_last_frame.x
	
	if dir > 0:
		flip_h = false
	elif dir < 0:
		flip_h = true
		
	unit_pos_last_frame = unit.global_position
#endregion

#region SIGNALS FUNCTIONS
#endregion

#region OTHER FUNCTIONS
func _damage_flash(health: int):
	modulate = Color.RED
	await get_tree().create_timer(0.05).timeout
	modulate = Color.WHITE
#endregion
