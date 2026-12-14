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
	if wood >= 10 and scrap >= 10 and rock >= 10 and gems >= 2:
		wood -= 10
		scrap -= 10
		rock -= 10
		gems -= 2
		get_tree().change_scene_to_file("res://Planets/Planet 1/P1 L1.tscn")
	pass # Replace with function body.


func _on_close_button_pressed() -> void:
	queue_free()
