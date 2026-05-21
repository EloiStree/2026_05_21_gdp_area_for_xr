class_name AreaXrFilterLayerMaskWhiteList
extends AreaXrFilterAbstract


@export_flags_3d_physics var layer_mask_white_list: int = 0xFFFFFFFF


func push_in_nodes(nodes: Array[Node]) -> void:

	## UNTESTED YET

	var result: Array[Node] = []
	
	for node in nodes:
		if not node is CollisionObject3D:
			continue

		var collision_object: CollisionObject3D = node as CollisionObject3D
		if collision_object.collision_layer & layer_mask_white_list != 0:
			result.append(node)
	
	notify_nodes_filtered(result)