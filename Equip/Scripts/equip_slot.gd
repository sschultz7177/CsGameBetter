class_name EquipSlot
extends Control

@onready var unit_art: TextureRect = $UnitArt
@onready var cost: Label = $Cost

var unit_data: UnitData
var slot_index: int = -1 # -1 means it's in the collection; 0-7 means it's in the active deck

func setup(data: UnitData, index: int = -1) -> void:
	unit_data = data
	slot_index = index
	if data == null:
		# Empty slot state: hide card visuals, keep slot size & drop target active
		unit_art.visible = false
		cost.visible = false
	else:
		# Filled slot state
		unit_art.visible = true
		cost.visible = true
		unit_art.texture = data.icon
		cost.text = str(data.cost)

func _get_drag_data(_at_position: Vector2) -> Variant:
	if unit_data == null:
		return null

	# 1. Create a floating preview of the card that follows the cursor
	var preview_container := Control.new()
	var preview_art := TextureRect.new()
	preview_art.texture = unit_art.texture
	preview_art.expand_mode = TextureRect.EXPAND_IGNORE_SIZE
	preview_art.stretch_mode = TextureRect.STRETCH_KEEP_ASPECT_COVERED
	preview_art.size = size * 1.1 # Slightly larger for visual feedback
	preview_art.position = -preview_art.size / 2.0 # Center under cursor
	preview_art.modulate.a = 0.85
	preview_container.add_child(preview_art)
	set_drag_preview(preview_container)

	# 2. Dim the original card while dragging
	modulate.a = 0.4

	# 3. Return the drag payload
	return {
		"unit": unit_data,
		"source_index": slot_index
	}

func _can_drop_data(_at_position: Vector2, data: Variant) -> bool:
	# Only allow dropping onto the 8 active deck slots (slot_index 0 to 7)
	if slot_index == -1:
		return false
	return typeof(data) == TYPE_DICTIONARY and data.has("unit")

func _drop_data(_at_position: Vector2, data: Variant) -> void:
	var dragged_unit: UnitData = data["unit"]
	var source_index: int = data["source_index"]

	if source_index == -1:
		# Dragged from Collection -> Active Deck
		PlayerData.swap_from_unlocked(slot_index, dragged_unit)
	else:
		# Dragged from Active Deck -> Another Active Deck Slot
		PlayerData.swap_deck_positions(source_index, slot_index)

func _notification(what: int) -> void:
	# Restore opacity if the player drops the card outside a valid slot
	if what == NOTIFICATION_DRAG_END:
		modulate.a = 1.0
