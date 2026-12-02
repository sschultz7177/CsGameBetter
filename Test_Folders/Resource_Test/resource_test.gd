extends Node2D
var wood
var scrap 
var rock 
var gems 

func _ready() -> void:
	Autosave2._load()
	wood = Autosave2.Saved.wood
	scrap = Autosave2.Saved.scrap
	rock = Autosave2.Saved.rock

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func _on_button_pressed() -> void:
	get_tree().change_scene_to_file("res://Menu_Folders/Main_Menu/main_menu.tscn")



func _on_wood_pressed() -> void:
	wood += 1
	print(wood)

func _on_scrap_pressed() -> void:
	scrap += 1
	print(scrap)

func _on_rock_pressed() -> void:
	rock = rock +1 
	print(rock)
	
func _exit_tree() -> void:
	Autosave2.Saved.wood = wood
	Autosave2.Saved.scrap = scrap
	Autosave2.Saved.rock = rock
	Autosave2._save()
