extends Node




@export var player_life : int :
	set(value):
		PlayerManager.player.set_life(value)
		player_life = value
	
