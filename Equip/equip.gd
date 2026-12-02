extends Node

signal shown
signal hidden


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	shown.emit()


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func _on_back_pressed() -> void:
	get_tree().change_scene_to_file("res://Menu_Folders/Main_Menu/main_menu.tscn")
	hidden.emit()
