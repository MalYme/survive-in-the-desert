extends Control


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	var item_datebase : Array[Item] = InventoryManager.item_db.ItemDB
	for item in item_datebase :
		print(item)
	
#TODO actuellement : quand KP1 appuyé, instantie la scene et print(la propriété database de la ressource _itemDB)
