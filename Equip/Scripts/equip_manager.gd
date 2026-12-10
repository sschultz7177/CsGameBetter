class_name DeckManager
extends Control

@export var all_unlocked_units: Array[UnitData] = []
@export var active_units: Array[UnitData] = []
@export var equip_slot_scene: PackedScene

@onready var equiped_grid: GridContainer = $VBoxContainer/EquippedGridGrid
@onready var collection_grid: GridContainer = $VBoxContainer/ScrollContainer/CollectionGrid

var selected_collection_unit: UnitData = null
var is_equipping_mode: bool = false

func _ready() -> void:
	# Ensure active_deck always has exactly 8 slots to prevent index out-of-bounds errors
	active_units.resize(8)
	
	# Setup the 8 top deck slots
	for i in range(equiped_grid.get_child_count()):
		var slot: EquipSlot = equiped_grid.get_child(i)
		slot.slot_index = i
		slot.slot_clicked.connect(_on_slot_clicked)
	
	refresh_ui()

func refresh_ui() -> void:
	# 1. Update Top 8 Active Deck Slots
	for i in range(8):
		var slot: EquipSlot = equiped_grid.get_child(i)
		slot.set_unit(active_units[i])
		slot.set_wobble(is_equipping_mode)
	
	# 2. Clear existing collection cards
	for child in collection_grid.get_children():
		child.queue_free()
		
	# 3. Populate bottom grid with cards NOT in the active deck
	for card in all_unlocked_units:
		if card != null and not active_units.has(card):
			var new_slot: EquipSlot = equip_slot_scene.instantiate()
			collection_grid.add_child(new_slot)
			new_slot.slot_index = -1
			new_slot.set_card(card)
			new_slot.slot_clicked.connect(_on_slot_clicked)


func _on_slot_clicked(clicked_slot: EquipSlot) -> void:
	# CASE 1: Clicked an unused card in the bottom collection
	if clicked_slot.slot_index == -1:
		_cancel_equipping_mode()
		selected_collection_unit = clicked_slot.card_data
		
		# Center the "Use" button right below the clicked card
		
	# CASE 2: In equipping mode and clicked one of the top 8 deck slots
	elif is_equipping_mode and clicked_slot.slot_index >= 0:
		active_units[clicked_slot.slot_index] = selected_collection_unit
		_cancel_equipping_mode()
		refresh_ui()



func _cancel_equipping_mode() -> void:
	is_equipping_mode = false
	selected_collection_unit = null
	for slot: EquipSlot in equiped_grid.get_children():
		slot.set_wobble(false)

# Clicking empty background space cancels selection/equipping mode
func _gui_input(event: InputEvent) -> void:
	if event is InputEventMouseButton and event.pressed and event.button_index == MOUSE_BUTTON_LEFT:
		_cancel_equipping_mode()
