extends Node

var inventory : Inventory = Inventory.new()


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	print(inventory.content)
	print(inventory.get_load())
	print(inventory.is_empty())
	var test_item : Item = load("res://Temp/test_item.tres")
	if not inventory.add_item(test_item):
		print("full")
	print(inventory.content)
	print(inventory.get_load())
	print(inventory.is_empty())
