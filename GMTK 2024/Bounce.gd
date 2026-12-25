extends Area2D


# Called when the node enters the scene tree for the first time.
func _ready():
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta):
	pass
	if $Bounce2.frame == 2:
		$Bounce2.stop()

func _on_body_entered(body):
	pass # Replace with function body.
	if body.is_in_group("player"):
		body.bounce()
		$Bounce2.play("default")
func reset():
	$Bounce2.frame = 0
