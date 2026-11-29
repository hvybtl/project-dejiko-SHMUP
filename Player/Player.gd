extends Area2D
const BULLET = preload("res://Player/player_bullet.tscn")
@onready var game_node=get_parent()
var lives = 4
var bombs = 2
#var LampOil = 10000
#var Rope = 10000
#const credit = 0
const SPEED = 5
var CanShoot = true
var Invulnerable=false
var frame_count=0
var time_since_death=0
var score = 0


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta):
	var direction = Vector2(0,0)
	
	if Input.is_action_pressed("UP"):
		direction.y-=1
	if Input.is_action_pressed("DOWN"):
		direction.y+=1
	if Input.is_action_pressed("LEFT"):
		direction.x-=1
	if Input.is_action_pressed("RIGHT"):
		direction.x+=1
	
	if Input.is_action_pressed("SHOOT") && CanShoot:
		shoot()
	direction=direction.normalized()
	position+=(direction)*SPEED
	
	if Invulnerable:
		if frame_count%5==0:
			%AnimatedSprite2D.show()
		else:
			%AnimatedSprite2D.hide()
	else:
		%AnimatedSprite2D.show()
	
	if frame_count-time_since_death==30:
		Invulnerable=false
	
	frame_count+=1
	
	

func shoot():
	var bullet=BULLET.instantiate()
	bullet.global_position=$BulletSource.global_position
	game_node.add_child(bullet)
	

func kill():
	if Invulnerable:
		return
	lives-=1
	Invulnerable=true
	time_since_death=frame_count
	if lives<0:
		#GameOver()
		queue_free()
