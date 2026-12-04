class_name inventorySlotUI extends Button

var slot_data : SlotData : set = set_slot_data
var take : SlotData

@onready var texture_rect: TextureRect = $TextureRect
@onready var label: Label = $Label
@onready var Equip : Node2D = $"../../.."
@onready var take_value: Label = $"../../../take_value"


func _ready() -> void:
	texture_rect.texture = null
	label.text = ""
	focus_entered.connect( item_focused ) 
	focus_exited.connect( item_unfocused )
	take_value.txt = take
	
func set_slot_data( value: SlotData ) -> void:
	slot_data = value
	if slot_data == null:
		return 
	texture_rect.texture = slot_data.item_data.texture
	label.text = str( slot_data.item_data.price  )
	

	
func item_focused() -> void:
	if slot_data != null:
		if slot_data.item_data != null:
			Equip.update_item_description( slot_data.item_data.description )
	pass

func item_unfocused() -> void:
	Equip.update_item_description( "" )
	pass


func _on_pressed() -> void:

	if slot_data != null:
		take = slot_data
		print(take)
	if slot_data == null:
		print(take)
		set_slot_data(take)
		print(take)
		
