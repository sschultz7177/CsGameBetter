extends Control

const UNIT_SLOT = preload("res://Equip/equip_slot.tscn")

@onready var equipped_grid: GridContainer = %EquippedGrid
@onready var unlocked_grid: GridContainer = %UnlockedGrid

func _ready() -> void:
	PlayerData.equip_changed.connect(refresh_ui)
	refresh_ui()

func refresh_ui() -> void:
	# 1. Populate Active Deck (Top 8)
	
	for child in equipped_grid.get_children():
		child.queue_free()
		
	for i in range(PlayerData.equipped_loadout.size()):
		var unit: UnitData = PlayerData.equipped_loadout[i]
		var slot: EquipSlot = UNIT_SLOT.instantiate()
		equipped_grid.add_child(slot)
		slot.setup(unit, i)
	
	# 2. Populate Collection (Unequipped cards)
	for child in unlocked_grid.get_children():
		child.queue_free()
		
	for unit in PlayerData.all_unlocked_units:
		if unit in PlayerData.equipped_loadout:
			continue
		var slot: EquipSlot = UNIT_SLOT.instantiate()
		unlocked_grid.add_child(slot)
		slot.setup(unit, -1)
