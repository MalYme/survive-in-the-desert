extends Control


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	change_show_value(100)
	PlayerManager.player.water_changed.connect(change_show_value)




func change_show_value(new_value : int) -> void :
	var shows_node_list : Array = get_tree().get_nodes_in_group("ShowWater")
	for node : Control in shows_node_list :
		if "text" in node :
			node.text = str(new_value)
			
		if "value" in node : 
			var tween : Tween = create_tween().set_ease(Tween.EASE_OUT)
			tween.tween_property(node,"value",new_value,.5)
