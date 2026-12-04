class_name InventoryUI extends Control

const INVENTORY_SLOT = preload("res://Equip/inventory_slot.tscn")

@export var data: InventoryData

@onready var equip_menu : Node2D = $"../.."

func _ready() -> void:
	equip_menu.shown.connect( update_inventory )
	equip_menu.hidden.connect( clear_inventory )
	clear_inventory()
	pass

func clear_inventory() -> void:
	for c in get_children():
		c.queue_free()

func update_inventory() -> void:
	for s in data.slots:
		var new_slot = INVENTORY_SLOT.instantiate()
		add_child(new_slot)
		new_slot.slot_data = s
		
	get_child(0).grab_focus()
