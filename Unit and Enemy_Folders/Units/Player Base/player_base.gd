extends CharacterBody2D
var money: float = 0.0
var money_per_second: float = 1
var MoneyUpgrade : int = 1
@onready var label: Label = $MoneyLabel 
@onready var timer: Timer = $MoneyTimer
@onready var health: Node = $Health
var upgradeMoney : int = 1
var upgradeBaseBaseHealth: int 

func _ready() -> void:
	timer.timeout.connect(_on_timer_timeout)
	update_money_display()
	Autosave2._load()
	upgradeMoney = Autosave2.Saved.upgradeMoney
	upgradeBaseBaseHealth = Autosave2.Saved.upgradeBaseBaseHealth
	if upgradeBaseBaseHealth > 0:
		health._upgradeBaseBaseHealth()
		

func _on_timer_timeout() -> void:
		money += money_per_second * upgradeMoney * MoneyUpgrade 
		update_money_display()



func update_money_display() -> void:
	label.text = "Money: $" + str(int(money))
	
const Sword_unit = preload("res://Unit and Enemy_Folders/Units/Sword Unit/sword_unit.tscn")
const tank = preload("res://Unit and Enemy_Folders/Units/Tank Unit/tank_unit.tscn")

func _on_money_upgrade_pressed() -> void:
	if money >= 60:
		money -= 60
		MoneyUpgrade += .5

func _on_button_pressed() -> void:
	if money >= 20: 
		money -= 20
		var new_object = Sword_unit.instantiate()
		new_object.scale = Vector2(.33, .33) 
		add_child(new_object)

func _on_tank_pressed() -> void:
	var new_object = tank.instantiate()
	new_object.scale = Vector2(0.33, .33)
	add_child(new_object)
