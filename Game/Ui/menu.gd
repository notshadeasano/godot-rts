extends Control

#region SIGNALS DECLARATIONS
#endregion

#region VARIABLES

#region REFERENCES
#endregion


#region OTHER
#endregion

#endregion

#region READY & PROCESS FUNCTIONS
#endregion

#region SIGNALS FUNCTIONS
func _on_play_button_pressed():
	get_tree().change_scene_to_file("res://Game/Level/level.tscn")

func _on_quit_button_pressed():
	get_tree().quit()

#endregion

#region OTHER FUNCTIONS
#endregion
