extends Control

var row_item_display_scene : PackedScene= preload("res://scenes/ItemDisplay/item_row.tscn")
var signle_item_display_scene : PackedScene = preload("res://scenes/SingleItemDispaly/single_item_dispaly.tscn")

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.




func _on_show_inv_button_pressed() -> void:
	if visible :
		hide()
		var node_to_kill : Array[Node] = get_tree().get_nodes_in_group("added")
		for node in node_to_kill:
			node.queue_free()
	else : 
		show()
		load_item()
	

func load_item() -> void :
	var items_list : Array = InventoryManager.inventory.content
	for index : int in len(items_list) :
		var item : Item = items_list[index]
		var instance : ItemRowDisplay = row_item_display_scene.instantiate()
		instance.set_item_display_value(item)
		instance.item_index=index
		instance.add_to_group("added")
		instance.item_pressed.connect(item_clicked)
		$ScrollContainer/VBoxContainer.add_child(instance)
		

func item_clicked(item_index : int) -> void :
	var items_list : Array[Item] = InventoryManager.inventory.content
	print(item_index)
	print(items_list[item_index].description)
	item_display_open(items_list[item_index],item_index)

func item_display_open(item : Item, item_index : int) -> void:
	var instance : ItemSingleDisplay = signle_item_display_scene.instantiate()
	instance.item = item
	instance.item_index = item_index
	add_child(instance)	


func _on_button_pressed() -> void:
	
	InventoryManager.inventory.add_item(load("res://Temp/test_item.tres"))
	
