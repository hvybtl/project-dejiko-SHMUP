extends Area2D
const BULLET = preload("res://Player/player_bullet.tscn")

enum ShotTypes {Spread,Centred,Homing}
@export var ShotType:ShotTypes

@onready var game_node=get_parent()
var lives = 4
var bombs = 2
var level = 0
var max_level=5
#var LampOil = 10000
#var Rope = 10000
#const credit = 0
const SPEED = 5
const FOCUSSPEED = 2.5
var CanShoot = true
var Invulnerable=false
var Bombing = false
var frame_count=0
var time_since_death=0
var time_bombing=0
var score = 0

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta):
	var focused = false
	var direction = Vector2(0,0)
	
	if Input.is_action_pressed("UP"):
		direction.y-=1
	if Input.is_action_pressed("DOWN"):
		direction.y+=1
	if Input.is_action_pressed("LEFT"):
		direction.x-=1
	if Input.is_action_pressed("RIGHT"):
		direction.x+=1
	
	if Input.is_action_pressed("FOCUS"):
		focused=true
		
	if Input.is_action_pressed("SHOOT") && CanShoot:
		match ShotType:
			ShotTypes.Spread:
				spread_shoot()
			ShotTypes.Centred:
				centre_shoot()
			ShotTypes.Homing:
				homing_shoot()
	
	if Input.is_action_just_pressed("BOMB") && bombs>0 && Bombing==false:
		Bombing=true
		bombs-=1
	
	if Bombing && time_bombing<45:
		bomb()
		time_bombing+=1
	if time_bombing>=45:
		Bombing=false
		time_bombing=0
		%BulletClear.scale=Vector2(0.01,0.01)
	
	if Input.is_action_just_pressed("CHANGESHOT"):
		ShotType=(ShotType+1)%ShotTypes.size()
	if Input.is_action_just_pressed("DEBUGLEVELUP"):
		level+=1
	
	direction=direction.normalized() #.rotated(rotation) could be evil control gimmick
	if focused:
		position+=(direction)*FOCUSSPEED
	else:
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
	
	

func centre_shoot():
	var bullets=[]
	for x in range(1+level*2):
		bullets.append(BULLET.instantiate())
		bullets[x].global_position=$BulletSource.global_position
		bullets[x].rotation=rotation
	
	game_node.add_child(bullets[0])
	
	for x in range(level*2):
		if x%2==0:
			bullets[x+1].global_position.x=bullets[0].global_position.x+(4*x)
		else:
			bullets[x+1].global_position.x=bullets[0].global_position.x-(4*x)
		game_node.add_child(bullets[x+1])
func spread_shoot():
	pass

func homing_shoot():
	pass


func bomb():
	var bullets=[]
	%BulletClear.scale=Vector2(time_bombing,time_bombing)
	%BulletClear.position=position
	for i in range(10):
		bullets.append(BULLET.instantiate())
		bullets[i].rotation=i*(2*PI/10)
		bullets[i].damage=50
		game_node.add_child((bullets[i]))
		bullets[i].global_position=$BulletSource.global_position

func kill():
	if Invulnerable:
		return
	lives-=1
	Invulnerable=true
	time_since_death=frame_count
	if lives<0:
		#GameOver()
		queue_free()


func _on_bullet_clear_area_entered(area):
	if area.has_method("ClearBullet"):
		area.ClearBullet()
