extends Control
class_name ItemSingleDisplay

signal close_panel() # Emmited when the player click the qui button
signal drop_item(item_index : int) #Emmited when the player click the drop button
signal use_item(item : Item, item_index : int)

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
	%Hp.text = str(item.get_hp_val())
	%Name.text = item.get_item_name()
	%Description.text = item.get_description()
	%SizeAndWeight.text = "Weight : " + str(item.get_weight()) + "\n Size : " + str(item.get_size())

func _on_quit_button_pressed() -> void:
	close_panel.emit()


func _on_drop_pressed() -> void:
	drop_item.emit(item_index)


func _on_use_pressed() -> void:
	use_item.emit(item,item_index)
	close_panel.emit()
