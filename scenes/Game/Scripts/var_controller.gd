
extends Node

@export_category("Player Stat")

@export var player_life : int :
	set(value):
		PlayerManager.player.set_life(value)
		player_life = value

@export var player_water : int :
	set(value):
		PlayerManager.player.set_water(value)
		player_water = value
	
@export var player_height : float :
	set(value):
		if value < 1.0 : value = 1.0
		elif value > 2.5 : value = 2.5
		PlayerManager.player.set_height(value)
		player_height = value
		
@export var player_strenght : int :
	set(value):
		if value < 0 : value = 0
		elif value > 100 : value = 100
		PlayerManager.player.set_strenght(value)
		player_strenght = value
		
@export var player_intelligence : int :
	set(value):
		if value < 0 : value = 0
		elif value > 100 : value = 100
		PlayerManager.player.set_intelligence(value)
		player_intelligence = value
		
@export var player_agility : int :
	set(value):
		if value < 0 : value = 0
		elif value > 100 : value = 100
		PlayerManager.player.set_agility(value)
		player_agility = value

@export var player_endurance : int :
	set(value):
		if value < 0 : value = 0
		elif value > 100 : value = 100
		PlayerManager.player.set_endurance(value)
		player_endurance = value

@export var player_creativity : int :
	set(value):
		if value < 0 : value = 0
		elif value > 100 : value = 100
		PlayerManager.player.set_creativity(value)
		player_creativity = value

@export var player_patience : int :
	set(value):
		if value < 0 : value = 0
		elif value > 100 : value = 100
		PlayerManager.player.set_patience(value)
		player_patience = value	

@export var player_stealth : int :
	set(value):
		if value < 0 : value = 0
		elif value > 100 : value = 100
		PlayerManager.player.set_stealth(value)
		player_stealth = value	

@export_category("Inventory")
