extends Node
var upgrade 

func _ready() -> void:
	Autosave2._load()
	upgrade = Autosave2.Saved.upgrade

func _on_test_upgrade_pressed() -> void:
	upgrade += 1    
	print(upgrade) 


func _exit_tree() -> void:
	Autosave2.Saved.upgrade = upgrade
	Autosave2._save()
