extends Node2D
var score = 0
var bombs = 0
var lives = 0
var level = 0
var shottype="none"
# Called when the node enters the scene tree for the first time.
func _ready():
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta):

	if get_node_or_null("./Player"):
		score = $Player.score
		bombs = $Player.bombs
		lives = $Player.lives
		shottype=$Player.ShotType
		level=$Player.level
	$VBoxContainer/Score.text="Score: %d" % score
	$VBoxContainer/Lives.text="Lives: %d" % lives
	$VBoxContainer/Bombs.text="Bombs: %d" % bombs
	$VBoxContainer/ShotType.text="Shottype: %d" % shottype
	$VBoxContainer/Level.text="Level: %d" % level
