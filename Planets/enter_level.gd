extends Node2D
var wood 
var scrap
var rock
var gems

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	Autosave2._load()
	wood = Autosave2.Saved.wood
	scrap = Autosave2.Saved.scrap
	rock = Autosave2.Saved.rock
	gems = Autosave2.Saved.gems


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func _on_conquer_button_pressed() -> void:

	pass # Replace with function body.


func _on_close_button_pressed() -> void:
	queue_free()
