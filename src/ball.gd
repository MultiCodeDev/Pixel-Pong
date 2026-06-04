extends RigidBody2D
class_name Ball

var arrow_resource = preload("uid://bsha0v1kthb7q")
var start_position: Vector2 = Vector2(Global.SCREEN_WIDTH/2.0, Global.SCREEN_HEIGHT/2.0)
const upper_min_bound:float = 350.1 
var arrow : Arrow

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	print("new ball")
	position = start_position
	linear_velocity = getRandomVelocity()
	arrow = arrow_resource.instantiate()
	arrow.rotate(linear_velocity.angle())
	#arrow.position += Vector2(5 * linear_velocity.angle(), 5 * linear_velocity.angle() )
	
	add_child(arrow)
	$Start_Timer.start()
	self.freeze = true
	
	#linear_velocity = Vector2(Global.rng.randf_range(200, 300), Global.rng.randf_range(200, 300))
	
func getRandomVelocity() -> Vector2:
	var isNegative: bool = Global.rng.randi_range(0, 1) == 1
	if isNegative:
		return Vector2(Global.rng.randf_range(-1 * Global.minimum_speed, -1 * upper_min_bound),
							Global.rng.randf_range(-1 * Global.minimum_speed, -1 * upper_min_bound))
	else:
		return Vector2(Global.rng.randf_range( Global.minimum_speed, upper_min_bound),
							Global.rng.randf_range(Global.minimum_speed, upper_min_bound))

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	pass
	
func _physics_process(_delta: float) -> void:
	var x_vel: float = linear_velocity.x
	var y_vel: float = linear_velocity.y
	# Keep horizontal velocity relatively fast
	x_vel = -1 * Global.minimum_speed if x_vel < 0 and x_vel > -1 * Global.minimum_speed \
		else Global.minimum_speed if x_vel > 0 and x_vel < Global.minimum_speed else x_vel
		
	# Clamp velocity to be in the range [-450, -150] and [150, 450]
	linear_velocity = Vector2(clampf(x_vel, -1 * Global.maximum_speed, Global.maximum_speed),
							clampf(y_vel, -1 * Global.maximum_speed, Global.maximum_speed))
		


func _on_start_timer_timeout() -> void:
	self.arrow.hide()
	self.freeze = false
