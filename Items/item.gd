extends Area2D
enum Type {Bomb,Life,Power}
@export var ItemType:Type
const RIGHTBOUND = 500
const LEFTBOUND = 0
const UPBOUND =0
const DOWNBOUND =500


func _ready():
	match ItemType:
		Type.Bomb:
			$Bomb.visible
		Type.Life:
			$Life.visible
		Type.Bomb:
			$Power.visible


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta):
	pass
