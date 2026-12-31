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

var _life : int = 100
var _max_life : int = 100

var _water : int = 100



signal life_changed(new_value : int) ## Emmited when the life of the player Changed
signal water_changed(new_value : int) ## Emmited when the water of the player Changed
signal stats_changed ## Emmited when one of the player stats change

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
func set_height(value : float) -> void : ## @experimental: Only for Debug with VarController
	_height = value
	stats_changed.emit()


func get_strenght() -> int :
	return _strenght
func set_strenght(value : int) -> void:
	_strenght = value
	stats_changed.emit()
func add_strencht(amount : int) -> void :
	set_strenght(max(get_strenght()+amount,100))
func reduct_strencht(amount : int) -> void :
	set_strenght(max(get_strenght()-amount,0))	

func get_intelligence() -> int :
	return _intelligence
func set_intelligence(value : int) -> void:
	_intelligence = value
	stats_changed.emit()
func add_intelligence(amount : int) -> void :
	set_intelligence(max(get_intelligence()+amount,100))
func reduct_intelligence(amount : int) -> void :
	set_intelligence(max(get_intelligence()-amount,0))	

func get_agility() -> int :
	return _agility
func set_agility(value : int) -> void:
	_agility = value
	stats_changed.emit()
func add_agility(amount : int) -> void :
	set_agility(max(get_agility()+amount,100))
func reduct_agility(amount : int) -> void :
	set_agility(max(get_agility()-amount,0))	

func get_endurance() -> int :
	return _endurance
func set_endurance(value : int) -> void:
	_endurance = value
	stats_changed.emit()
func add_endurance(amount : int) -> void :
	set_endurance(max(get_endurance()+amount,100))
func reduct_endurance(amount : int) -> void :
	set_endurance(max(get_endurance()-amount,0))	

func get_creativity() -> int :
	return _creativity
func set_creativity(value : int) -> void:
	_creativity = value
	stats_changed.emit()
func add_creativity(amount : int) -> void :
	set_creativity(max(get_creativity()+amount,100))
func reduct_creativity(amount : int) -> void :
	set_creativity(max(get_creativity()-amount,0))

func get_patience() -> int :
	return _patience
func set_patience(value : int) -> void:
	_patience = value
	stats_changed.emit()
func add_patience(amount : int) -> void :
	set_patience(max(get_patience()+amount,100))
func reduct_patience(amount : int) -> void :
	set_patience(max(get_patience()-amount,0))	

func get_stealth() -> int :
	return _stealth
func set_stealth(value : int) -> void:
	_stealth = value
	stats_changed.emit()
func add_stealth(amount : int) -> void :
	set_stealth(max(get_stealth()+amount,100))
func reduct_stealth(amount : int) -> void :
	set_stealth(max(get_stealth()-amount,0))	



func set_max_life(value : int) -> void :
	_max_life = value
func add_max_life(amount : int) -> void :
	_max_life += amount
func reduct_max_life(amount : int) -> void :
	_max_life -= amount
func get_max_life() -> int :
	return _max_life
	

func set_life(value : int) -> void :
	_life = value
	life_changed.emit(value)
func get_life() -> int :
	return _life
func add_life(amount : int) -> void : 
	if get_life() + amount >= get_max_life() :
		set_life(get_max_life())
	else:
		set_life(get_life()+amount)
func reduct_life(amount : int) -> void : 
	set_life(get_life()-amount)

func set_water(value : int) -> void :
	_water = value
	water_changed.emit(value)
func get_water() -> int :
	return _water
func add_water(amount : int) -> void :
	set_water(min(get_water()+amount,100))
func reduct_water(amount : int) -> void :
	set_water(max(get_water()-amount,0))
	
