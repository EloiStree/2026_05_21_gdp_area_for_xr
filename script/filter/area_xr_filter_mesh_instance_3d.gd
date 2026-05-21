class_name AreaXrFilterMeshInstance3D	
extends AreaXrFilterAbstract

signal on_mesh_instance_3d_filtered(meshes:Array[MeshInstance3D])



@export var last_mesh_filtered:Array[MeshInstance3D] = []
@export var last_nodes_filtered:Array[Node] = []


func push_in_nodes(nodes:Array[Node]):
	var result:Array[MeshInstance3D] = []
	var node_result:Array[Node] = []

	for n in nodes:
		if n is MeshInstance3D:
			result.append(n)
			node_result.append(n)

	last_mesh_filtered = result
	last_nodes_filtered = node_result

	on_mesh_instance_3d_filtered.emit(result)
	notify_nodes_filtered(node_result)	
	
	
	
