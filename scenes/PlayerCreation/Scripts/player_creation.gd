extends Control

var player:  Player = Player.new()



enum Age {
	KID,
	TEEN,
	ADULT,
	OLD,
}

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	player.age = "kid"


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	pass


func create_player() -> void :
	PlayerManager.player = player


func _on_age_list_item_selected(index: int) -> void:
	match index:
		0:
			player.age = "kid"
		1:
			player.age = "teen"
		2:
			player.age = "adult"
		3:
			player.age = "age"
			



func _on_create_player_button_pressed() -> void:
	var InputNameNode : LineEdit = get_tree().get_first_node_in_group("InputName")
	var player_name : String = InputNameNode.text.strip_edges()
	if player_name == "" : return
	player.set_name(player_name)
	create_player()
	seed(player_name.hash())
	get_tree().change_scene_to_file("res://scenes/PlayerOverview/player_overview.tscn")
