extends Node

signal equip_changed

@export var all_unlocked_units: Array[UnitData] = []
@export var equipped_loadout: Array[UnitData] = [] # Size 10

func _ready() -> void:
	var sword: UnitData = preload("res://Equip/sword.tres")
	var tank : UnitData = preload("res://Equip/tank.tres")
	all_unlocked_units = [sword,tank]
	equipped_loadout = [sword, tank]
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
