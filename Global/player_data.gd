extends Node

signal equip_changed

@export var all_unlocked_units: Array[UnitData] = []
@export var equipped_loadout: Array[UnitData] = [] 
@onready var added_units


func _ready() -> void:
	Autosave2._load()
	equipped_loadout = Autosave2.Saved.equipped_loadout
	all_unlocked_units = Autosave2.Saved.all_unlocked_units
	added_units = Autosave2.Saved.added_units
	var sword: UnitData = preload("res://Equip/sword.tres")
	var tank : UnitData = preload("res://Equip/tank.tres")
	if added_units == false:
		all_unlocked_units = [sword,tank]
		added_units = true
	equipped_loadout.resize(10)
	

func swap_from_unlocked(equipped_index: int, new_unit: UnitData) -> void:
	if new_unit in equipped_loadout:
		return
	equipped_loadout[equipped_index] = new_unit
	equip_changed.emit()

func swap_deck_positions(index_a: int, index_b: int) -> void:
	if index_a == index_b:
		return
	var temp: UnitData = equipped_loadout[index_a]
	equipped_loadout[index_a] = equipped_loadout[index_b]
	equipped_loadout[index_b] = temp
	equip_changed.emit()
func unequip_slot(index: int) -> void:
	if index < 0 or index >= equipped_loadout.size():
		return
	var removed_unit = equipped_loadout[index]
	if removed_unit == null:
		return
	equipped_loadout[index] = null
	if not all_unlocked_units.has(removed_unit):
		all_unlocked_units.append(removed_unit)
	equip_changed.emit()

func _exit_tree() -> void:
	Autosave2.Saved.equipped_loadout = equipped_loadout
	Autosave2.Saved.all_unlocked_units = all_unlocked_units
	Autosave2.Saved.added_units = added_units
	Autosave2._save()
