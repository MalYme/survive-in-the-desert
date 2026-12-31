
extends HFlowContainer
class_name ItemRowDisplay

var child_min_x_size : float = 0
var item_index : int

signal item_pressed(item_index : int)## Emmited when the mouse button is pressed on the item row

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	set_optimized_child_min_x_size()
	#print("Item Index : " + str(item_index))


func set_min_size_to_child(new_size : int ) -> void :
	var childs : Array[Node] = self.get_children()
	for label : Label in childs:
		label.custom_minimum_size = Vector2(new_size,0)

func set_optimized_child_min_x_size() -> void :
	child_min_x_size = size.x / (get_child_count()+1)

func set_item_display_value(item : Item) -> void :
	%Name.text = item.get_item_name()
	%Weight.text = str(item.get_weight())
	%Size.text = str(item.get_size())
	%Food.text = str(item.get_food_val())
	%Money.text =str(item.get_money_val())
	%Water.text = str(item.get_water_val())
	%Hp.text = str(item.get_hp_val())


func _gui_input(event: InputEvent) -> void:
	if event is InputEventMouseButton:
		if event.pressed :
			item_pressed.emit(item_index)
			

	
