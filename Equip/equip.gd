extends Node

signal shown
signal hidden

@onready var item_description: Label = $item_description
var grabbed_slot_data: SlotData = null

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	shown.emit()
	EquipSaveScript.load_equip()


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func _on_back_pressed() -> void:
	get_tree().change_scene_to_file("res://Menu_Folders/Main_Menu/main_menu.tscn")
	hidden.emit()

func update_item_description(new_text : String) -> void:
	item_description.text = new_text

func _exit_tree() -> void:
	EquipSaveScript.save_equip()
	pass
