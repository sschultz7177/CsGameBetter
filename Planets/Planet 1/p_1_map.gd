extends Node2D
const UI = preload("res://Planets/enter_level.tscn")

# Called when the node enters the scene tree for the first time.
# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass




func _on_level_1_button_pressed() -> void:
	var interaction = UI.instantiate()
	interaction.position = Vector2(1000, 1000)
	get_tree().current_scene.call_deferred("add_child", interaction)


func _on_back_pressed() -> void:
	get_tree().change_scene_to_file("res://Menu_Folders/Map/map.tscn")

func go_to_scene() -> void:
	get_tree().change_scene_to_file("res://Planets/Planet 1/P1 L1.tscn")
