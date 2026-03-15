extends CharacterBody3D

const MOUSE_SENS: float = 0.5
const MAX_SPEED: float = 50
const ACCEL: float  = 15
const DEACCEL: float  = 20
var cur_speed: float = 0

func _ready() -> void:
	Input.mouse_mode = Input.MOUSE_MODE_CAPTURED
	
func _input(event: InputEvent) -> void:
	if event is InputEventMouseMotion:
		rotation_degrees.y -= event.relative.x * MOUSE_SENS 
func _physics_process(delta: float) -> void:
	if not is_on_floor(): velocity += get_gravity()*delta
	var input_direction: Vector2 = Input.get_vector("Left", 'Right', "Down", "Up")
	var move_direction: Vector3 = (transform.basis * Vector3(input_direction.x, 0, -input_direction.y).normalized())
	if move_direction:
		cur_speed = move_toward(cur_speed, MAX_SPEED, ACCEL * delta)
		velocity.x = cur_speed * move_direction.x
		velocity.z = cur_speed * move_direction.z
	else:
		cur_speed = 0
		velocity.x = move_toward(velocity.x, cur_speed, DEACCEL * delta)
		velocity.z = move_toward(velocity.z, cur_speed, DEACCEL * delta)
	
	move_and_slide()
