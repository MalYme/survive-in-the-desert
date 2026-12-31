extends Control

var row_item_display_scene : PackedScene= preload("res://scenes/ItemDisplay/item_row.tscn")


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
	for item : Item in items_list :
		var instance : Control = row_item_display_scene.instantiate()
		instance.set_item_display_value(item)
		instance.add_to_group("added")
		$ScrollContainer/VBoxContainer.add_child(instance)
		


func _on_button_pressed() -> void:
	
	InventoryManager.inventory.add_item(load("res://Temp/test_item.tres"))
	
