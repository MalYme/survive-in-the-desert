extends Control


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	update_stats()
	PlayerManager.player.stats_changed.connect(update_stats)

func update_stats() -> void:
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




func _on_show_stats_button_toggled(toggled_on: bool) -> void:
	if toggled_on : show()
	elif not toggled_on : hide()
