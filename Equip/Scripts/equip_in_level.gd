extends Control

const UNIT_SLOT = preload("res://Equip/equip_slot.tscn")
const SWORD_UNIT = preload("res://Unit and Enemy_Folders/Units/Sword Unit/sword_unit.tscn")

@onready var active_loadout: GridContainer = %ActiveLoadout

func _ready() -> void:
	load_loadout()

func load_loadout() -> void:
	# Clear any placeholder slots in the editor
	for child in active_loadout.get_children():
		child.queue_free()
		
	# Loop through the exact order of PlayerData.equipped_loadout
	for i in range(PlayerData.equipped_loadout.size()):
		var unit: UnitData = PlayerData.equipped_loadout[i]
		var slot: EquipSlot = UNIT_SLOT.instantiate()
		
		active_loadout.add_child(slot)
		slot.setup(unit, i)
