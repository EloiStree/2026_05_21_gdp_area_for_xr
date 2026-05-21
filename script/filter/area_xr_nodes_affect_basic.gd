class_name AreaXrNodesAffectBasic
extends Node

@export var to_affect:AreaXrGroupOfNodes

func get_nodes() -> Array[Node]:
	return to_affect.get_nodes()

func group_random_color():
	for node in get_nodes():
		if node:
			var random_color = Color(randf(), randf(), randf())
			_set_color_surface_to_node(node, random_color)

func group_queue_free():
	for node in get_nodes():
		if node:
			node.queue_free()

func group_boardcast_set_text(text:String):
	group_broadcast_method_call_with_one_value("set_text", text)

func group_set_code(text:String):
	for node in get_all_nodes_in_childrens_recursive_from_source():
		if node and node.has_method("set_code"):
			node.call("set_code", text)


func group_get_all_scripts_in_node_and_childrens(script_type:Script)->Array[Node]:
	var nodes:Array[Node] = get_all_nodes_in_childrens_recursive_from_source()
	nodes = remove_double(nodes)
	var nodes_with_script: Array[Node] = []
	for node in nodes:
		if node and node.get_script() == script_type:
			nodes_with_script.append(node)
	return nodes_with_script

func remove_double(array:Array[Node])->Array[Node]:
	var unique_array: Array[Node] = []
	for item in array:
		if not unique_array.has(item):
			unique_array.append(item)
	return unique_array


func group_set_visible(is_visible:bool):
	for node in get_nodes():
		if node:
			node.visible = is_visible

func group_set_visible_recursively(is_visible:bool):
	for node in get_all_nodes_in_childrens_recursive_from_source():
		if node:
			node.visible = is_visible

func group_show():
	for node in get_nodes():
		if node:
			node.show()

func group_hide():
	for node in get_nodes():
		if node:
			node.hide()

func group_show_recursively():
	for node in get_all_nodes_in_childrens_recursive_from_source():
		if node:
			node.show()

func group_hide_recursively():
	for node in get_all_nodes_in_childrens_recursive_from_source():
		if node:
			node.hide()

			

func group_set_surface_red():
	group_set_surface_color(Color(1,0,0))
	
func group_set_surface_green():
	group_set_surface_color(Color(0,1,0))

func group_set_surface_color(color:Color):
	for node in get_nodes():	
		if node:
			_set_color_surface_to_node(node, color)

func _set_color_surface_to_node(node:Node, color:Color):	
	var children = get_all_nodes_in_childrens_recursive(node)
	children.append(node)
	var mesh_instances := find_mesh_instances_3d_in_nodes(children)
	for mesh in mesh_instances:
		var mesh_instance: MeshInstance3D = mesh
		var material: StandardMaterial3D = mesh_instance.get_surface_override_material(0)
		if material:
			material.albedo_color = color	

func group_set_random_rotation():
	for node in get_nodes():
		if node:
			node.rotation_degrees = Vector3(randf()*360, randf()*360, randf()*360)
	
	
func group_move_global(direction:Vector3):
	for node in get_nodes():
		if node:
			node.global_translate(direction)
	
func group_scale_local_with_float(scale:float):
	for node in get_nodes():
		if node:
			node.scale *= scale

func group_scale_local_with_vector3(scale:Vector3):
	for node in get_nodes():
		if node:
			node.scale *= scale

func group_rotate_euler_xyz_local(euler_rotation_xyz:Vector3):
	for node in get_nodes():
		if node:
			node.rotate_x(euler_rotation_xyz.x)
			node.rotate_y(euler_rotation_xyz.y)
			node.rotate_z(euler_rotation_xyz.z)

func group_rotate_euler_xyz_global(euler_rotation_xyz:Vector3):
	for node in get_nodes():
		if node:
			node.global_rotate(Vector3(1,0,0), euler_rotation_xyz.x)
			node.global_rotate(Vector3(0,1,0), euler_rotation_xyz.y)
			node.global_rotate(Vector3(0,0,1), euler_rotation_xyz.z)
	

func find_mesh_instances_3d_in_nodes(nodes:Array[Node])->Array[MeshInstance3D]:
	var mesh_instances:Array[MeshInstance3D] = []
	for node in nodes:
		if node is MeshInstance3D:
			mesh_instances.append(node)
	return mesh_instances




func remove_self_of_array(nodes:Array[Node], node_to_remove:Node):
	for i in range(nodes.size() - 1, -1, -1):
		if nodes[i] == node_to_remove:
			nodes.remove_at(i)



func get_all_nodes_in_parent_recursive(node:Node)->Array[Node]:
	var nodes:Array[Node] = []
	var parent = node.get_parent()
	if parent:
		nodes += get_all_nodes_in_parent_recursive(parent)
	return nodes



func get_all_nodes_parents_and_childrens_recursive(node:Node)->Array[Node]:
	var nodes:Array[Node] = []
	nodes += get_all_nodes_in_parent_recursive(node)
	nodes += get_all_nodes_in_childrens_recursive(node)
	return nodes

func get_node_and_all_childrens_not_recusively(node:Node) -> Array[Node]:
	var nodes:Array[Node] = []
	nodes.append(node)
	for child in node.get_children():
		nodes.append(child)
	return nodes


func get_all_nodes_in_childrens_recursive(node:Node)->Array[Node]:
	var nodes:Array[Node] = []
	var queue:Array[Node] = [node]
	
	while queue.size() > 0:
		var current = queue.pop_front()
		for child in current.get_children():
			nodes.append(child)
			queue.append(child)	
	return nodes

func get_all_nodes_in_childrens_recursive_from_source()->Array[Node]:
	var nodes:Array[Node] = []
	for node in get_nodes():
		nodes += get_all_nodes_in_childrens_recursive(node)
	return nodes	

func group_broadcast_method_call(method_name:String):
	for node in get_all_nodes_in_childrens_recursive_from_source():
		if node and node.has_method(method_name):
			node.call(method_name)

func group_broadcast_method_call_with_one_value(method_name:String, value):
	for node in get_all_nodes_in_childrens_recursive_from_source():
		if node and node.has_method(method_name):	
			node.call(method_name, value)

func group_broadcast_method_call_with_two_values(method_name:String, value1, value2):
	for node in get_all_nodes_in_childrens_recursive_from_source():
		if node and node.has_method(method_name):
			node.call(method_name, value1, value2)

func group_broadcast_method_call_with_three_values(method_name:String, value1, value2, value3):
	for node in get_all_nodes_in_childrens_recursive_from_source():
		if node and node.has_method(method_name):
			node.call(method_name, value1, value2, value3)


func group_broadcast_method_call_with_vector2(method_name:String, value:Vector2):
	group_broadcast_method_call_with_one_value(method_name, value)

func group_broadcast_method_call_with_vector3(method_name:String, value:Vector3):
	group_broadcast_method_call_with_one_value(method_name, value)

func group_broadcast_method_call_with_color(method_name:String, value:Color):
	group_broadcast_method_call_with_one_value(method_name, value)

func group_broadcast_set_variable(variable_name:String, value):
	for node in get_all_nodes_in_childrens_recursive_from_source():
		if node and node.has_variable(variable_name):
			node.set(variable_name, value)

func group_broadcast_signal_hook_connect(signal_name:String, callback :Callable):
	for node in get_all_nodes_in_childrens_recursive_from_source():
		if node and node.has_signal(signal_name):
			node.connect(signal_name, callback)


func group_broadcast_get_code_as_array() -> Array[String]:
	var nodes: Array[Node] = get_all_nodes_in_childrens_recursive_from_source()
	nodes = remove_double(nodes)
	var codes: Array[String] = []
	for node in nodes:
		if not is_instance_valid(node):
			continue
		if node.has_method("get_code"):
			var code: String = node.call("get_code")
			if code: 
				codes.append(code)
	return codes

func print_code_in_childrens():
	var text :String= get_broadcast_get_code()
	print("Code:\n" + text)

func get_broadcast_get_code()-> String:
	var codes: Array[String] = group_broadcast_get_code_as_array()
	return "\n".join(codes)

func get_broadcast_get_code_with_split(split:String="")-> String:
	var codes: Array[String] = group_broadcast_get_code_as_array()
	return split.join(codes)


func group_duplicate_from_source() -> Array[Node]:
	var new_nodes: Array[Node] = []
	for node in get_nodes():
		if node:
			var new_node = node.duplicate()
			node.get_parent().add_child(new_node)
			new_nodes.append(new_node)
	return new_nodes
