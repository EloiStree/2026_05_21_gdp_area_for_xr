class_name AreaXrFilterGroupWhiteList
extends AreaXrFilterAbstract

@export var white_list_group:Array[String]

func push_in_nodes(nodes:Array[Node]):
	# NOT TESTED YET
	var result:Array[Node] = []
	for node in nodes:
		for group in white_list_group:
			if node.is_in_group(group):
				result.append(node)
				break
	notify_nodes_filtered(result)