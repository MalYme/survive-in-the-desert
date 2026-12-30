extends Control

## Emmited when the Create PLayer button is pressed after the player_name has been getted
signal player_creation(player_name : String , player_age : String)

var player_age : String


enum Age {
	KID,
	TEEN,
	ADULT,
	OLD,
}

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	player_creation.connect(PlayerManager.create_player)


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	pass



func _on_age_list_item_selected(index: int) -> void:
	match index:
		0:
			player_age = "kid"
		1:
			player_age = "teen"
		2:
			player_age = "adult"
		3:
			player_age = "age"

## Set the engine seed to a hash of the parameter [param player_name] and [param player_passed_age]
func set_seed(player_name : String , player_passed_age : String) -> void: 

	var seed_string : String = player_name+player_passed_age
	var seed_hash : int = seed_string.hash()
	seed(seed_hash)


func _on_create_player_button_pressed() -> void:
	var InputNameNode : LineEdit = get_tree().get_first_node_in_group("InputName")
	var player_name : String = InputNameNode.text.strip_edges()
	if player_name == "" or player_age == "" : return
	set_seed(player_name,player_age)
	player_creation.emit(player_name,player_age)
	
	get_tree().change_scene_to_file("res://scenes/PlayerOverview/player_overview.tscn")
