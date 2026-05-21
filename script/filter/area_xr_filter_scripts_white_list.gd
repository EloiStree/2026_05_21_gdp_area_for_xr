class_name AreaXrFilterScriptsWhiteList
extends AreaXrFilterAbstract

@export var scripts_white_list:Array[Script]=[]

func push_in_nodes(nodes:Array[Node]):
	var result:Array[Node] = []
	for node in nodes:
		var script:Script = node.get_script()
		if script in scripts_white_list:
			result.append(node)
	notify_nodes_filtered(result)
	
	