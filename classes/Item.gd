extends Resource
class_name Item


@export var id : StringName
@export var name : String
@export var icon : Texture2D
@export_multiline var description : String
@export var weight : int 
@export var size : int
@export_category("Item Value")
@export var money_value : int
@export var water_value : int
@export var food_value : int
@export var hp_value : int


func get_id() -> StringName :
	return id
func get_item_name() -> String : 
	return name
func get_description() -> String :
	return description
func get_weight() -> int : 
	return weight
func get_size() -> int : 
	return size
func get_money_val() -> int:
	return money_value
func get_water_val() -> int :
	return water_value
func get_food_val() -> int :
	return food_value
func get_hp_val() -> int :
	return hp_value
	
func use(player : Player,item_index : int) -> void :
	player.add_life(get_hp_val())
	player.add_water(get_water_val())
	InventoryManager.inventory.del_item(item_index)





	
