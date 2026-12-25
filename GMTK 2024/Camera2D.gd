extends Camera2D
var goal_position

# Called when the node enters the scene tree for the first time.
func _ready():
	pass # Replace with function body.
	var window = get_viewport().get_visible_rect().size
	print(window)

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta):
	pass
	goal_position = $"../CharacterBody2D".global_position
	global_position = lerp(global_position, goal_position, 0.1)
