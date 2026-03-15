extends Node3D
@onready var animation: AnimationPlayer = $AnimationPlayer
@onready var audio: AudioStreamPlayer = $AudioStreamPlayer
@onready var hit_box: Area3D = $HIT
@onready var camera: Camera3D



# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	animation.play('idle')

func _input(event: InputEvent) -> void:
	if event is InputEventMouseButton:
		audio.play()
		animation.play('shoot', -1, 1.5)
		check_and_shoot()
		
func check_and_shoot() -> void:
	var enemies: Array[Area3D] = hit_box.get_overlapping_areas()
	enemies.sort_custom(func(a, b): return global_position.distance_to(a.global_position) < global_position.distance_to(b.global_position))
	print(enemies)
	for enemy: Area3D in enemies:
		var res = check_ray_cast_query(enemy.global_position)
		print(res)
		if (res.collider == enemy):
			print("SHOOT")
			break
		else:
			print("NO SHOOT")
const RAY_LENGTH = 1000
	
func check_ray_cast_query(final_pos: Vector3) -> Dictionary:
	var space_state = get_world_3d().direct_space_state
	var mousepos = get_viewport().get_mouse_position()
	
	var origin = camera.project_ray_origin(mousepos)
	var end = final_pos
	var query = PhysicsRayQueryParameters3D.create(origin, end)
	query.collide_with_areas = true
	var result = space_state.intersect_ray(query)
	return result
	
	
