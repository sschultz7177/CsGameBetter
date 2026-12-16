extends Node

const save_location = "user://SaveFile.txt"
var Saved: Dictionary = {
	"upgradeMoney": 1 ,
	"wood": 50,
	"scrap": 50,
	"rock": 50,
	"gems": 10,
	"upgradeBaseBaseHealth": 0,
	"XP": 5000,
	"upgradeSwordHealth": 0,
}

func _ready() -> void:
	_load()




func _save():
	var file = FileAccess.open(save_location, FileAccess.WRITE)
	file.store_var(Saved.duplicate())
	file.close()


func _load():
	if FileAccess.file_exists(save_location):
		var file = FileAccess.open(save_location, FileAccess.READ)
		var data = file.get_var()
		file.close()
		
		var save_data = data.duplicate()
		Saved.upgradeMoney = save_data.upgradeMoney
		Saved.wood = save_data.wood
		Saved.scrap = save_data.scrap
		Saved.rock = save_data.rock
		Saved.gems = save_data.gems
		Saved.upgradeBaseBaseHealth = save_data.upgradeBaseBaseHealth #if something wrong 1) add letter to save file name 2) delete save button in menu scene 3) 
		Saved.XP = save_data.XP
		Saved.upgradeSwordHealth = save_data.upgradeSwordHealth




#func _exit_tree() -> void:
	#Autosave2.Saved.variable = variable
	#Autosave2._save()


#func _ready() -> void:
	#Autosave2._load()
	#variable = Autosave2.Saved.variable
