extends Panel

#region SIGNALS DECLARATIONS
#endregion

#region VARIABLES

#region REFERENCES
@onready var header_text: Label = $HeaderText
#endregion


#region OTHER
#endregion

#endregion

#region READY & PROCESS FUNCTIONS
#endregion

#region SIGNALS FUNCTIONS
func _on_menu_button_pressed():
	get_tree().change_scene_to_file("res://Game/Ui/menu.tscn")
#endregion

#region OTHER FUNCTIONS
func set_screen(winning_team: String):
	visible = true
	header_text.text = winning_team + " team has won!"
#endregion
