extends Node2D

#region SIGNALS DECLARATIONS
#endregion

#region VARIABLES

#region REFERENCES
@onready var end_screen = $CanvasLayer/EndScreen
#endregion


#region OTHER
var units = {
	Unit.Team.PLAYER: 0,
	Unit.Team.AI: 0
}

#endregion

#endregion

#region READY & PROCESS FUNCTIONS
func _ready():
	for unit in get_tree().get_nodes_in_group("Unit"):
		if unit is not Unit:
			continue
		
		units[unit.team] += 1
		unit.OnDie.connect(_on_unit_die)
#endregion

#region SIGNALS FUNCTIONS
#endregion

#region OTHER FUNCTIONS
func _on_unit_die(unit: Unit):
	units[unit.team] -= 1
	_check_win_condition()

func _check_win_condition():
	var winner = 0
	var teams_alive = 0
	
	for team in units:
		if units[team] > 0: 
			teams_alive += 1
			winner = team
	
	if teams_alive > 1: 
		return
	
	var team_name = Unit.Team.keys()[winner]
	print(team_name + " team has won!")
	end_screen.set_screen(team_name)
#endregion
