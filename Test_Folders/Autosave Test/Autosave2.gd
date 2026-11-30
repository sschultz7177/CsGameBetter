extends Node

const save_location = "user://SaveFile.json"
var Saved: Dictionary = {
	"upgrade": 0
	
	
	
	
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
		Saved.upgrade = save_data.upgrade


# SAVING Autosave2.Saved.( your variable ) = ( your variable )
#Autosave2._save()
# LOADING Autosave2._load() 
