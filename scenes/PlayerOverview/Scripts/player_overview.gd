extends Control


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	print(PlayerManager.player.get_name())
	print(PlayerManager.player.

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	pass
