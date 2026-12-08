extends Node
var upgradeMoney
var upgradeBaseHealth
var XP
func _ready() -> void:
	Autosave2._load()
	upgradeMoney = Autosave2.Saved.upgradeMoney
	upgradeBaseHealth = Autosave2.Saved.upgradeBaseHealth
	XP = Autosave2.Saved.XP
func _on_test_upgrade_pressed() -> void:
	if XP >= 100:
		XP -= 100
		upgradeMoney += 1    
	print(upgradeMoney) 


func _exit_tree() -> void:
	Autosave2.Saved.upgradeMoney = upgradeMoney
	Autosave2.Saved.upgradeBaseHealth = upgradeBaseHealth
	Autosave2.Saved.XP = XP
	Autosave2._save()


func _on_button_pressed() -> void:
	if XP >= 100:
		XP -=100
		upgradeBaseHealth += 1 
	
	print(upgradeBaseHealth)
	


func _on_back_pressed() -> void:
	get_tree().change_scene_to_file("res://Menu_Folders/Main_Menu/main_menu.tscn")
