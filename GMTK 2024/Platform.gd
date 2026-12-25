extends AnimatedSprite2D


# Called when the node enters the scene tree for the first time.
func _ready():
	pass # Replace with function body.
	

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta):
	pass



	


func _on_area_2d_body_entered(body):
	pass # Replace with function body.
	if body.is_in_group("player"):
		$".".frame = 1


func _on_area_2d_body_exited(body):
	if body.is_in_group("player"):
		$StaticBody2D/CollisionShape2D.set_deferred("disabled", true)
		$Area2D/CollisionShape2D.set_deferred("disabled", true)
		visible = false
		
func reset():
	$StaticBody2D/CollisionShape2D.set_deferred("disabled", false)
	$Area2D/CollisionShape2D.set_deferred("disabled", false)
	visible = true
