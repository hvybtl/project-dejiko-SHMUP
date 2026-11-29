extends Area2D

var damage_taken=0
# Called when the node enters the scene tree for the first time.
func _ready():
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta):
	var damage_string = "%d" % damage_taken
	%Label.text=damage_string

func take_damage(damage):
	damage_taken+=damage



func _on_area_entered(area):
	if area.has_method("kill"):
		area.kill()
	area.position.y+=100
	area.scale*=2
