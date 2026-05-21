class_name AreaXrNerfDartTailCollision
extends Node

@export var dart_tip: Node3D
@export var collision_shape: CollisionShape3D
@export var mesh_capsule_debug: Node3D


@export_group("Capsule Debug")
@export var shape :Shape3D
@export var capsule_radius: float = 0.015   
@export var previous_tip_position: Vector3 = Vector3.ZERO
@export var current_tip_position: Vector3 = Vector3.ZERO
@export var last_frame_distance: float = 0.0
@export var last_frame_direction: Vector3 = Vector3.ZERO
@export var time_between_frames: float = 0.0
@export var meter_per_second: float = 0.0
@export var delta_frame_per_second: float = 0.0


func _ready() -> void:
	if not dart_tip:
		dart_tip = get_parent()  # fallback	

	current_tip_position = dart_tip.global_position
	previous_tip_position = current_tip_position

	shape = collision_shape.shape
	if shape is CapsuleShape3D:
		var capsule: CapsuleShape3D = shape
		capsule_radius = capsule.radius
	else:
		push_error("CollisionShape3D must use a CapsuleShape3D for NerfDartTailCollision to work properly.")


func _physics_process(delta: float) -> void:
	if not dart_tip or not collision_shape or not shape:
		return
	
	# Update positions
	previous_tip_position = current_tip_position
	current_tip_position = dart_tip.global_position
	
	# Direction and distance the tip traveled this frame
	var direction: Vector3 = current_tip_position - previous_tip_position
	var distance: float = direction.length()
	last_frame_distance = distance	
	
	if distance < 0.001:
		# Almost no movement → small capsule at current position
		collision_shape.global_position = current_tip_position
		collision_shape.global_basis = Basis.IDENTITY
		_update_capsule(0.05)
		return
	last_frame_direction = direction.normalized()

	var dir_normalized: Vector3 = direction.normalized()
	
	# Middle point between previous and current position
	var mid_point: Vector3 = (previous_tip_position + current_tip_position) * 0.5
	
	# Update collision shape position and rotation
	collision_shape.global_position = mid_point
	var look_vector: Vector3 = current_tip_position - mid_point
	if look_vector.length() > 0.001:
		var up_vector: Vector3 = Vector3.UP
		if abs(look_vector.normalized().dot(Vector3.UP)) > 0.99:
			up_vector = Vector3.RIGHT
		var basis = collision_shape.global_basis.looking_at(look_vector.normalized(), up_vector)
		collision_shape.global_basis = basis
	
	var capsule_height: float = distance 
	_update_capsule(capsule_height)
	_update_debug_mesh_capsule(current_tip_position, previous_tip_position, capsule_radius)

	time_between_frames = delta
	if delta > 0:
		meter_per_second = distance / delta
		delta_frame_per_second = 1.0 / delta


func _update_capsule(height: float) -> void:
	if collision_shape.shape is CapsuleShape3D:
		var capsule: CapsuleShape3D = collision_shape.shape
		capsule.height = height
		capsule.radius = capsule_radius


func _update_debug_mesh_capsule(tip , previous, radius):
	if not mesh_capsule_debug:
		return
	
	var direction = tip - previous
	var distance = direction.length()
	
	if distance < 0.001:
		mesh_capsule_debug.global_position = tip
		mesh_capsule_debug.global_basis = Basis.IDENTITY
		mesh_capsule_debug.scale = Vector3(radius, radius, radius)
		return
	
	var mid_point = (tip + previous) * 0.5
	mesh_capsule_debug.global_position = mid_point
	var look_direction = (tip - previous).normalized()
	if (mesh_capsule_debug.global_position -tip).length()>0.01:
		var up_vector = Vector3.UP
		if abs(look_direction.dot(Vector3.UP)) > 0.99:
			up_vector = Vector3.RIGHT
		mesh_capsule_debug.look_at_from_position(mid_point, tip, up_vector)

	mesh_capsule_debug.scale = Vector3(radius*2, radius*2, distance)
