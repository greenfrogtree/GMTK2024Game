extends CharacterBody2D
@export var spawn_point = Vector2(0,0)
@onready var explosion = preload("res://explosion.tscn")
const SPEED = 300.0
const JUMP_VELOCITY = -400.0
var jumping = false
# Get the gravity from the project settings to be synced with RigidBody nodes.
var gravity = ProjectSettings.get_setting("physics/2d/default_gravity")
var coyote_time = 0
var bounced = false
var bouncing = false
var dead = false
var death_point
var jump_cooldown = 0
func _physics_process(delta):
	# Add the gravity.
	if Input.is_action_pressed("reset"):
		die()
		get_parent().reset_level()
	if bouncing:
		if is_on_floor():
			bouncing = false
	if dead:
		global_position = lerp(global_position,spawn_point,1)
		bouncing = false
		if global_position == spawn_point:
			$Circle2.visible = true
			dead = false
		else:
			return null;
	jump_cooldown -= delta
	coyote_time -= delta
	# Handle jump.
	jumping = false

	if Input.is_action_pressed("ui_accept") or Input.is_action_pressed("jump"):
		jumping = true
		if velocity.y >= 0:
			jumping = false
			pass
		if bouncing:
			jumping = false
		if coyote_time >=0:
			if jump_cooldown <= 0:
				velocity.y = JUMP_VELOCITY*2
				jumping = true
			coyote_time = 0
	if is_on_floor():
		coyote_time = 0.1	
	if not is_on_floor():
		if jumping:
			if jump_cooldown <=0:
				velocity.y += (gravity * delta)*2
		else:
			velocity.y += (gravity * delta)*4
		$Circle2.scale.y=move_toward($Circle2.scale.y, 0.253, 0.2)
		$Circle2.scale.x=move_toward($Circle2.scale.x, 0.184, 0.2)

	if is_on_floor():
		$Circle2.scale.y=move_toward($Circle2.scale.y, 0.23, 0.2)
		$Circle2.scale.x=move_toward($Circle2.scale.x, 0.23, 0.2)
		
	# Get the input direction and handle the movement/deceleration.
	# As good practice, you should replace UI actions with custom gameplay actions.
	var direction = Input.get_axis("ui_left", "ui_right")
	if direction:
		velocity.x = move_toward(velocity.x,direction * SPEED, 50)
	elif Input.is_action_pressed("right"):
		velocity.x = move_toward(velocity.x, SPEED, 50)
	elif Input.is_action_pressed("left"):
		velocity.x = move_toward(velocity.x, -SPEED, 50)
	else:
		velocity.x = move_toward(velocity.x, 0, 30)
	$Circle2.skew = -velocity.x/1500
	if is_on_floor() and velocity.x != 0:
		$CPUParticles2D.emitting = true
	else:
		$CPUParticles2D.emitting = false
	if bounced:
		velocity.y = JUMP_VELOCITY*4
		jumping = false
		bounced = false
		bouncing = true
		jump_cooldown = 0.2

	#print(jumping)
	move_and_slide()
func bounce():
	bounced = true
func die():
	death_point = global_position
	$Circle2.visible = false
	dead = true
	$"../CPUParticles2D2".global_position = death_point
	$"../CPUParticles2D2".emitting = true
	#respawn
	
