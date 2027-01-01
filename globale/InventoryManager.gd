
extends Node
var inventory : Inventory = Inventory.new()
var item_db : ItemDatabase = preload("res://Item/_ItemDB.tres")
var item_spawner_scene : PackedScene = preload("res://scenes/ItemSpawner/item_spawner.tscn")


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	print("------Inventory init stat-------------")
	print("load :" + str(inventory.get_load()))
	print("is empty : " + str(inventory.is_empty()))
	print("inventory content : " + str(inventory.content))
	print("---------------------------------------")
	
func _process(delta: float) -> void:
	if Input.is_action_just_pressed("ItemSpawerOpen") : item_spawner_toggle()
	
	
func load_item_spawner() -> void :
	var instance : Control = item_spawner_scene.instantiate()
	instance.add_to_group("ItemSpawner")
	instance.z_index = 10
	add_child(instance)

func unload_item_spawner() -> void :
	get_tree().get_first_node_in_group("ItemSpawner").queue_free()

func item_spawner_toggle() -> void :
	if len(get_tree().get_nodes_in_group("ItemSpawner")) != 1 :
		load_item_spawner()
	else :
		unload_item_spawner()
