extends Node
var upgradeMoney: int = 1
var upgradeBaseBaseHealth
var upgradeSwordHealth
var XP
func _ready() -> void:
	Autosave2._load()
	upgradeMoney = Autosave2.Saved.upgradeMoney
	upgradeBaseBaseHealth = Autosave2.Saved.upgradeBaseBaseHealth
	XP = Autosave2.Saved.XP
	upgradeSwordHealth = Autosave2.Saved.upgradeSwordHealth
func _on_test_upgrade_pressed() -> void:
	if XP >= 100:
		XP -= 100
		upgradeMoney += 1    
	print(upgradeMoney) 


func _exit_tree() -> void:
	Autosave2.Saved.upgradeMoney = upgradeMoney
	Autosave2.Saved.upgradeBaseBaseHealth = upgradeBaseBaseHealth
	Autosave2.Saved.XP = XP
	Autosave2.Saved.upgradeSwordHealth = upgradeSwordHealth
	Autosave2._save()


func _on_button_pressed() -> void:
	if XP >= 100:
		XP -=100
		upgradeBaseBaseHealth += 50
	
	print(upgradeBaseBaseHealth)
	


func _on_back_pressed() -> void:
	get_tree().change_scene_to_file("res://Menu_Folders/Main_Menu/main_menu.tscn")


func _on_upgrade_sword_health_pressed() -> void:
	if XP >= 100:
		XP -= 100
		upgradeSwordHealth += 20
		print(XP)
		print(upgradeSwordHealth)
