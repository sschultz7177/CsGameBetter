class_name inventorySlotUI extends Button

var slot_data : SlotData : set = set_slot_data
var take : SlotData



@onready var texture_rect: TextureRect = $TextureRect
@onready var label: Label = $Label
@onready var equip : Node2D = $"../../.."
@onready var take_value: Label = $"../../../take_value"

func _ready() -> void:
	texture_rect.texture = null
	label.text = ""
	focus_entered.connect( item_focused ) 
	focus_exited.connect( item_unfocused )
	
func set_slot_data( value: SlotData ) -> void:
	slot_data = value
	if slot_data == null:
		return 
	texture_rect.texture = slot_data.item_data.texture
	label.text = str( slot_data.item_data.price  )
	

	
func item_focused() -> void:
	if slot_data != null:
		if slot_data.item_data != null:
			equip.update_item_description( slot_data.item_data.description )
	pass

func item_unfocused() -> void:
	equip.update_item_description( "" )
	pass


func _on_pressed() -> void:
	if slot_data != null and equip.grabbed_slot_data == null:
		equip.grabbed_slot_data = slot_data
		set_slot_data(null)
		print("Took: ", equip.grabbed_slot_data)
		
	elif slot_data == null and equip.grabbed_slot_data != null:
		set_slot_data(equip.grabbed_slot_data)
		equip.grabbed_slot_data = null
		print("Placed: ", slot_data)
