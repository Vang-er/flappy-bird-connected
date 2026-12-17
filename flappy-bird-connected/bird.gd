extends CharacterBody2D
const gravity : int = 1000
const max_velcoity : int = 600
const bird_speed : int = -500
var isflying : bool = false
var isfalling : bool = false 
const init_pos = Vector2(100,400)

func _ready():
	reset()
func reset():
	isfalling = false
	isflying = false
	position = init_pos
	set_rotation(0)
func _physics_process(delta):
	if isflying or isfalling:
		velocity.y += gravity * delta
		if velocity.y > max_velcoity:
			velocity.y = max_velcoity
		if isflying:
			set_rotation(deg_to_rad(velocity.y * 0.05))
			$AnimatedSprite2D.play()
		elif isfalling:
			set_rotation(PI/2)
			$AnimatedSprite2D.stop()
		move_and_collide(velocity * delta)
	else:
		$AnimatedSprite2D.stop()
func flap():
	velocity.y = bird_speed
