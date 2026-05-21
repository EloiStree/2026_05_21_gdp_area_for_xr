class_name AreaXrFilterGroupBlackList
extends AreaXrFilterAbstract

@export var black_list_group:Array[String]

func push_in_nodes(nodes:Array[Node]):
	# NOT TESTED YET
	var result:Array[Node] = []
	for node in nodes:
		var is_blacklisted = false
		for group in black_list_group:
			if node.is_in_group(group):
				is_blacklisted = true
				break
		if not is_blacklisted:
			result.append(node)
	notify_nodes_filtered(result)