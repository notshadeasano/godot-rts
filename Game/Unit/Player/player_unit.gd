extends Node

#region SIGNAL DECLARATIONS
#endregion

#region VARIABLES

#region REFERENCES
@onready var selection_visual = $"../SelectionVisual"
#endregion


#region OTHER
#endregion

#endregion

#region READY & PROCESS FUNCTIONS
#endregion

#region SIGNAL FUNCTIONS
#endregion

#region OTHER FUNCTIONS
func toggle_selection_visual(toggle: bool):
	selection_visual.visible = toggle
#endregion
