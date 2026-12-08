extends Node2D

var XP
# Called when the node enters the scene tree for the first time.
func _ready():
	Autosave2._load()
	XP = Autosave2.Saved.XP

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func _on_button_pressed() -> void:
	XP+= 100
	get_tree().change_scene_to_file("res://Menu_Folders/Map/map.tscn")

func _exit_tree() -> void:
	Autosave2.Saved.XP = XP
	Autosave2._save()
