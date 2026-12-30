extends Control


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	%Name.text = "Name : " + str(PlayerManager.player.get_name())
	%Age.text = "Age : " + str(PlayerManager.player.get_age())
	%Height.text = "Height : " + str(snapped(PlayerManager.player.get_height(),0.01)) + 'm'
	%Strenght.text = "Strenght : " + str(PlayerManager.player.get_strenght()) + "/100"
	%Intelligence.text ="Inteligence : " + str(PlayerManager.player.get_intelligence()) + "/100"
	%Agility.text ="Agility : " + str(PlayerManager.player.get_agility()) + "/100"
	%Endurance.text ="Endurance : " + str(PlayerManager.player.get_endurance()) + "/100"
	%Creativity.text ="Creativity : " + str(PlayerManager.player.get_creativity()) + "/100"
	%Patience.text ="Patience : " + str(PlayerManager.player.get_patience()) + "/100"
	%Stealth.text ="Stealth : " + str(PlayerManager.player.get_stealth()) + "/100"
	

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	pass


func _on_button_pressed_temp() -> void:
	get_tree().change_scene_to_file("res://scenes/Game/game.tscn")
