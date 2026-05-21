class_name AreaXrFilterAllChildrens
extends AreaXrFilterAbstract


@export var use_recusively:bool=true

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

func push_in_nodes(nodes:Array[Node]):
	
	var result:Array[Node] = []
	for n in nodes:
		result += get_all_nodes_in_childrens_recursive(n)
	notify_nodes_filtered(result)
	
