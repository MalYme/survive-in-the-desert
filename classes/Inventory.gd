
extends Resource
class_name Inventory

@export var _inventory_size : int = 30
@export var content : Array[Item]

var _is_full : bool = false
var _inventory_load : int

signal inventory_content_changed


func is_empty() -> bool :
	return content == [] 

func _calculate_load() -> void :
	if not is_empty():
		var inv_load : int = 0
		for item in content:
			inv_load += item.get_size()
		_inventory_load = inv_load
	_is_full = _inventory_load == _inventory_size


func _can_add_item(item_load : int) -> bool :
	_calculate_load()
	if _is_full : return false
	if get_load() + item_load > _inventory_size : return false
	return true

func add_item(item : Item) -> bool : 
	if _can_add_item(item.get_size()) :
		content.append(item)
		_calculate_load()
		inventory_content_changed.emit()
		return true
	return false
	
func get_load() -> int : 
	_calculate_load()
	return _inventory_load

func drop_item(item_index : int, player_strenght : int) -> Item :
	if item_index >= len(content): return 
	if is_empty() : return 
	if content[item_index].weight > player_strenght:
		return 
	inventory_content_changed.emit()
	return content.pop_at(item_index)
	
func del_item(item_index : int) -> void :
	if is_empty() : return 
	if item_index >= len(content): return 
	inventory_content_changed.emit()
	return content.pop_at(item_index)
	
func get_food_value() -> int :
	var total_food : int = 0
	for item in content :
		total_food+=item.get_food_val()
	return total_food

func get_water_value() -> int :
	var total_water : int = 0
	for item in content :
		total_water+=item.get_water_val()
	return total_water

func get_hp_value() -> int :
	var total_hp : int = 0
	for item in content :
		total_hp+=item.get_hp_val()
	return total_hp
