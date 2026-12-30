extends Node




@export var player_life : int :
	set(value):
		PlayerManager.player.set_life(value)
		player_life = value

@export var player_water : int :
	set(value):
		PlayerManager.player.set_water(value)
		player_water = value
	
