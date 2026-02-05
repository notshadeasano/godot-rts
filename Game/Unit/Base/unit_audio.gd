extends AudioStreamPlayer2D

#region SIGNALS DECLARATIONS
#endregion

#region VARIABLES

#region REFERENCES
@export var take_damage_sfx: AudioStream
#endregion


#region OTHER

#endregion

#endregion

#region READY & PROCESS FUNCTIONS
func _ready():
	var unit = get_parent()
	
	unit.OnTakeDamage.connect(_play_take_damage_sfx)
#endregion

#region SIGNALS FUNCTIONS
#endregion

#region OTHER FUNCTIONS
func _play_take_damage_sfx(health: int):
	_play_sound(take_damage_sfx)

func _play_sound(audio: AudioStream):
	stream = audio
	play()
#endregion
