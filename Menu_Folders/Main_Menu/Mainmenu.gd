extends Control

func _on_start_pressed() -> void:
	get_tree().change_scene_to_file("res://Menu_Folders/Map/map.tscn")


func _on_equip_pressed() -> void:
	get_tree().change_scene_to_file("res://Equip/equip_menu.tscn")


func _on_upgrades_pressed() -> void:
	get_tree().change_scene_to_file("res://Upgrades/upgrades.tscn")


func _on_settings_pressed() -> void:
	get_tree().change_scene_to_file("res://Menu_Folders/Settings/settings.tscn")


func _on_quit_pressed() -> void:
	get_tree().quit()

func _on_test_scene_pressed() -> void:
	get_tree().change_scene_to_file("res://Test_Folders/In Level Test/In_Level_Test.tscn")


func _on_resource_test_pressed() -> void:
	get_tree().change_scene_to_file("res://Test_Folders/Resource_Test/ResourceTest.tscn")


func _on_button_pressed() -> void:
	var file_path = "user://SaveFile.txt"
	
	# Check if the file exists before trying to delete it
	if FileAccess.file_exists(file_path):
		var error = DirAccess.remove_absolute(file_path)
		get_tree().quit()
		if error == OK:
			print("file deleted")
		else:
			print("failed", error)
	else:
		print("file does not exist")
