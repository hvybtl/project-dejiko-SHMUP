extends Area2D


var speed=30
const RANGE = 1000
var travelled=0
var direction=Vector2.UP
@export var damage = 10
@onready var PLAYER = get_node("../Player")
# Called when the node enters the scene tree for the first time.
func _ready():
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta):
	position+=direction.rotated(rotation)*speed
	travelled+=speed
	if travelled>RANGE:
		queue_free()


func _on_area_entered(area):
	if area.has_method("take_damage"):
		area.take_damage(damage)
		PLAYER.score+=10
		queue_free()
