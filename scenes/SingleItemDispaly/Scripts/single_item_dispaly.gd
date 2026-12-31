extends Control
class_name ItemSingleDisplay

var item : Item
var item_index : int =- 1
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	assert(item != null,"Error by : "+str(name)+" | No item to display : perhaps item parameter wasn't set during instanciation")
	assert(item_index != -1,"Error by : "+str(name)+" | No item_index registered : perhaps item_index parameter wasn't set during instanciation")
	%ItemIcon.texture = item.icon
	%Money.text = str(item.get_money_val())
	%Water.text = str(item.get_water_val())
	%Food.text = str(item.get_food_val())
