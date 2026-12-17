extends Node
var isgamerun : bool
var game_over: bool
var scroll
var score
const scrolspeed : int = 4
var screen_size : Vector2i
var ground_height : int
var pipes : Array
const pipe_delay : int = 100
const pipe_range : int = 200


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	new_game() # Replace with function body.
func new_game():
	isgamerun = false
	game_over = false
	score = 0
	scroll = 0
	$Bird.reset()
func _input(event):
	if game_over == false:
		if event is InputEventMouseButton:
			if event.button_index == MOUSE_BUTTON_LEFT and event.pressed:
				if isgamerun == false:
					start_game()
				else:
					if $Bird.isflying:
						$Bird.flap()
func start_game():
	isgamerun = true
	$Bird.isflying = true
	$Bird.flap()
# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
