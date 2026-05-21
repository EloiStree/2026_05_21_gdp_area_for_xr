
class_name AreaObserveEnterExitToNodesArray
extends Node



signal on_active_state_changed(is_active:bool)
signal on_down()
signal on_up()
signal on_node_entering_valide(node:Node)
signal on_node_exiting_valide(node:Node)
signal on_nodes_array_updated(nodes:Array[Node3D])


@export var observed_area:Area3D
@export var has_nodes:bool=false
@export var in_zone_nodes:Array[Node3D]

@export var clean_for_null_interval_in_seconds:float=0.1

func is_pressed()->bool:
	return in_zone_nodes.size()>0

func is_released()->bool:
	return not is_pressed()

func check_if_active()-> bool:
	_set_as_active(in_zone_nodes.size()>0)
	return has_nodes

func _set_as_active(value_on:bool):
	var changed:bool= value_on != has_nodes
	has_nodes = value_on
	if changed:
		if has_nodes:
			#print('Down')
			on_down.emit()
		else :
			#print('Up')
			on_up.emit()
		#print('Changed')
		on_active_state_changed.emit(value_on)
@export var listen_at_area_collision:bool=true
@export var listen_at_body_collision:bool=true
func _ready():
	
	if listen_at_area_collision:
		observed_area.area_entered.connect(_on_area_entered)
		observed_area.area_exited.connect(_on_area_exited)
	if listen_at_body_collision:
		observed_area.body_entered.connect(_on_body_entered)
		observed_area.body_exited.connect(_on_body_exited)
	print("test")
	var cleanup_timer := Timer.new()
	cleanup_timer.wait_time = clean_for_null_interval_in_seconds
	cleanup_timer.autostart = true
	cleanup_timer.timeout.connect(_remove_null_in_array_and_check)
	add_child(cleanup_timer)

func _remove_null_in_array_and_check():
	#TODO; SHOULD WORK NOT TESTED
	for i in range(in_zone_nodes.size() - 1, -1, -1):
		if in_zone_nodes[i]==null:
			in_zone_nodes.remove_at(i)
	check_if_active()
	on_nodes_array_updated.emit(in_zone_nodes)
	
func _on_body_entered(body: Node3D) -> void:
	print("Body entered: ", body)
	_add_node(body)

func _on_body_exited(body: Node3D) -> void:
	print("Body exited: ", body)
	_remove_node(body)

func _on_area_entered(area: Area3D) -> void:
	print("Area in ",area)
	if area ==null:
		return
	_add_node(area)

func _on_area_exited(area: Area3D) -> void:	
	print("Area out",area)
	if area ==null:
		return
	_remove_node(area)

		
		
func _add_node(node: Node3D):
	if node == null or in_zone_nodes.has(node):
		return
	in_zone_nodes.append(node)
	_remove_null_in_array_and_check()
	on_node_entering_valide.emit(node)
	on_nodes_array_updated.emit(in_zone_nodes)

func _remove_node(node: Node3D):
	if node == null or not in_zone_nodes.has(node):
		return
	in_zone_nodes.erase(node)
	_remove_null_in_array_and_check()
	on_node_exiting_valide.emit(node)
	on_nodes_array_updated.emit(in_zone_nodes)
		
func debug_print_log(text:String):
	print(text)
	
func debug_print_warning(text:String):
	push_warning(text)
	
func debug_print_error(text:String):
	push_error(text)
	
func debug_pause_editor_with_warning(text:String):
	push_warning(text)
	get_tree().paused = true
func debug_pause_editor():
	get_tree().paused = true
	
