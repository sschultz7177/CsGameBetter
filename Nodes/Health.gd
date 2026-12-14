class_name Health
extends Node
signal on_change (current : int, max : int)
signal on_take_damage ()
signal on_die ()
const win_screen = preload("res://Other_Files/Win Screen/win_screen.tscn")
const lose_screen = preload("res://Other_Files/Lose Screen/lose_screen.tscn")
enum PostDeath {DestroyNode, Lose, Win}
var upgradeBaseBaseHealth
var upgradeSwordHealth
var current : int
@export var max : int = 100
var upgrade : int = 1


@export var PostDeathAction : PostDeath

func _ready():
	current = max
	Autosave2._load()
	upgradeBaseBaseHealth = Autosave2.Saved.upgradeBaseBaseHealth
	upgradeSwordHealth = Autosave2.Saved.upgradeSwordHealth

func _upgradeBaseBaseHealth():
	current += upgradeBaseBaseHealth

func _upgradeSwordHealth():
	current += upgradeSwordHealth

func take_damage(amount : int):
	current -= amount
	on_change.emit(current,max)
	on_take_damage.emit()
	
	if current <= 0:
		die()

func get_health() -> int:
	return current

func die():
	on_die.emit()
	if PostDeathAction == PostDeath.DestroyNode:
		get_parent().queue_free()
	elif PostDeathAction == PostDeath.Win:
		var new_object = win_screen.instantiate()
		new_object.position = Vector2(1000, 540)
		get_tree().current_scene.call_deferred("add_child", new_object)
		get_parent().queue_free()
	elif PostDeathAction == PostDeath.Lose:
		var new_object = lose_screen.instantiate()
		new_object.position = Vector2(1000, 540)
		get_tree().current_scene.call_deferred("add_child", new_object)
		get_parent().queue_free()
		
