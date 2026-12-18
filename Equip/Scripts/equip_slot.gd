class_name EquipSlot
extends Control

const SWORD_UNIT = preload("res://Unit and Enemy_Folders/Units/Sword Unit/sword_unit.tscn")

@onready var unit_art: TextureRect = $UnitArt
@onready var cost: Label = $Cost

var unit_data: UnitData
var slot_index: int = -1 # -1 means it's in the collection; 0-9 means it's in the active deck
var _is_dragging: bool = false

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
	if get_tree().get_first_node_in_group("unit_spawn") != null:
		return null

	if unit_data == null:
		return null

	_is_dragging = true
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
	modulate.a = 0.4
	
	return { "unit": unit_data, "source_index": slot_index }

func _can_drop_data(_at_position: Vector2, data: Variant) -> bool:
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
	if what == NOTIFICATION_DRAG_END:
		if _is_dragging:
			
			modulate.a = 1.0
			if not is_drag_successful() and slot_index != -1 and unit_data != null:
				PlayerData.unequip_slot(slot_index)
			_is_dragging = false


func _gui_input(event: InputEvent) -> void:
	if event is InputEventMouseButton and event.pressed and event.button_index == MOUSE_BUTTON_LEFT:
		spawn_unit()

func spawn_unit() -> void:
	# Make sure the slot isn't empty and has a scene assigned
	if unit_data == null or unit_data.unit_scene == null:
		return
	var spawn_point = get_tree().get_first_node_in_group("unit_spawn")
	if spawn_point == null:
		return
	var new_unit = unit_data.unit_scene.instantiate()
	new_unit.scale = unit_data.spawn_scale
	get_tree().current_scene.add_child(new_unit)
	new_unit.global_position = spawn_point.global_position
	print("spawned!")
