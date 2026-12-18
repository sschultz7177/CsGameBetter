class_name UnitData 
extends Resource

enum target {None, otherGuy}

@export var Name : String
@export var cost : int
@export var icon : Texture2D
@export var description : String
@export var targets : target
@export var unit_scene: PackedScene
@export var spawn_scale: Vector2 = Vector2(0.33, 0.33)
