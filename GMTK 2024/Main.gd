extends Node2D
var levels = [
	"res://Main Menu.tscn",
	"res://Level1.tscn",
]
@export var current_level = 0
# Called when the node enters the scene tree for the first time.
func _ready():
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta):
	pass
func next():
	get_tree().change_scene_to_file(levels[current_level+1])
func reset_level():
	$Level.scale = Vector2(1,1)
	for i in $Level.get_children():
		if i.get_script() != null:
			i.reset()
func won():
	#Play win sound/ use await	
	print($ColorRect.get_modulate())
	$ColorRect.set_modulate(lerp($ColorRect.get_modulate(), Color(1,1,1,1), 0.5))
	await get_tree().create_timer(1).timeout
	next()
