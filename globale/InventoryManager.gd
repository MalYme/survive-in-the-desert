
extends Node
var inventory : Inventory = Inventory.new()


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	print("------Inventory init stat-------------")
	print("load :" + str(inventory.get_load()))
	print("is empty : " + str(inventory.is_empty()))
	print("inventory content : " + str(inventory.content))
	print("---------------------------------------")
