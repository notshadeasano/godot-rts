extends ProgressBar

#region SIGNALS DECLARATIONS
#endregion

#region VARIABLES

#region REFERENCES
@onready var unit: Unit = get_parent()
#endregion



#region OTHER
#endregion

#endregion

#region READY & PROCESS FUNCTIONS
func _ready() -> void:
	max_value = unit.max_hp
	value = max_value
	visible = false
	
	unit.OnTakeDamage.connect(_update_value)
#endregion

#region SIGNALS FUNCTIONS
#endregion

#region OTHER FUNCTIONS
func _update_value(health: int):
	value = health
	visible = value < max_value
#endregion
