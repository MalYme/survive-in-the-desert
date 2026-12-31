@tool
extends HFlowContainer

@export var child_min_x_size : int = 100 :
	set(value):
		set_min_size_to_child(value)
		child_min_x_size = value
@export_tool_button("Optimized child_min_x_size", "Callable") var child_min_x_size_action = set_optimized_child_min_x_size

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass

func set_min_size_to_child(new_size : int ) -> void :
	var childs : Array[Node] = self.get_children()
	for label : Label in childs:
		label.custom_minimum_size = Vector2(new_size,0)
		print(label.name)

func set_optimized_child_min_x_size() -> void :
	child_min_x_size = size.x / (get_child_count()+1)



	
