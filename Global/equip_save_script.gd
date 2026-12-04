extends Node

const SAVE_PATH = "user://"
const INVENTORY_DATA : InventoryData = preload("res://Equip/equip_menu.tres")

signal menu_loaded
signal menu_saved

var current_equip : Dictionary = {
	items = []
	
}

func save_equip() -> void:
	update_item_data()
	var file := FileAccess.open( SAVE_PATH + "save.sav", FileAccess.WRITE)
	var save_json = JSON.stringify( current_equip )
	file.store_line( save_json )
	menu_saved.emit()
	print("Sjlshdf")
	
	pass

func load_equip() -> void:
	print("Hi")
	
	pass

func update_item_data() -> void:
	current_equip.items = INVENTORY_DATA.get_save_data()
