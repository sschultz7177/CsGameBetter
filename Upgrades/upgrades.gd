extends Node
var upgrade
const player_base = preload("res://Unit and Enemy_Folders/Units/Player Base/player_base.gd")

func _ready() -> void:
	Autosave2._load()
	upgrade = Autosave2.Saved.upgrade

func _on_test_upgrade_pressed() -> void:
	upgrade += 1    
	print(upgrade) 


func _exit_tree() -> void:
	Autosave2.Saved.upgrade = upgrade
	Autosave2._save()
