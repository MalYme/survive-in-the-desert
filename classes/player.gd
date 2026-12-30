extends Object
class_name Player

var _name : String
var _age : String
var _height : float
var _strenght : int 
var _intelligence : int 
var _agility : int 
var _endurance : int
var _creativity : int 
var _patience : int 
var _stealth : int 



func _set_stat_100() -> int :
	return randi_range(0,100)

func _set_height() -> float :
	return randf_range(1,2.5)

func set_all_stat() -> void :
	_height = _set_height()
	_strenght = _set_stat_100()
	_intelligence = _set_stat_100()
	_agility = _set_stat_100()
	_endurance = _set_stat_100()
	_creativity = _set_stat_100()
	_patience = _set_stat_100()
	_stealth = _set_stat_100()

func set_name(player_name : String) -> void :
	_name = player_name
func get_name() -> String : 
	return _name	
func set_age(age : String) -> void: 
	_age = age
func get_age() -> String : 
	return _age
func get_height() -> float :
	return _height
func get_strenght() -> int :
	return _strenght
func get_intelligence() -> int :
	return _intelligence
func get_agility() -> int :
	return _agility
func get_endurance() -> int :
	return _endurance
func get_creativity() -> int :
	return _creativity
func get_patience() -> int :
	return _patience
func get_stealth() -> int :
	return _stealth


	
