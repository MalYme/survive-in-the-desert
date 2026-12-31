extends Node


var player : Player

# Called when the node enters the scene tree for the first time.
func _init() -> void:
	player = Player.new()
	player.set_name("INIT PLAYER")
	player.set_age("adutl")
	player.set_all_stat()

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	pass

func create_player(player_name : String, player_age : String) -> void:
	player = Player.new()
	player.set_age(player_age)
	player.set_name(player_name)
	player.set_all_stat()
	
func use_item(item : Item,item_index : int) -> void:
	item.use(player,item_index)
