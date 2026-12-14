class_name EquipSlot
extends Control

signal slot_clicked(slot: EquipSlot)

@export var slot_index: int = -1
var unit_data: UnitData

@onready var unit_art: TextureRect = $UnitArt
@onready var cost: Label = $Cost

func set_unit(new_data: UnitData) -> void:
	unit_data = new_data
	if unit_data:
		unit_art.texture = unit_data.texture
		cost.text = str(unit_data.cost)
		unit_art.visible = true
	else:
		# Empty slot state
		unit_art.visible = false
		cost.text = ""

func _gui_input(event: InputEvent) -> void:
	if event is InputEventMouseButton and event.pressed and event.button_index == MOUSE_BUTTON_LEFT:
		slot_clicked.emit(self)
