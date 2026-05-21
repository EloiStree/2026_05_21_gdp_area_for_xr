class_name AreaXrFilterScriptsBlackList
extends AreaXrFilterAbstract

@export var scripts_black_list:Array[Script]=[]

func push_in_nodes(nodes:Array[Node]):
	var result:Array[Node] = []
	for node in nodes:
		var is_in_black_list:bool=false
		for script in scripts_black_list:
			if node.get_script() == script:
				is_in_black_list=true
				break
		if not is_in_black_list:
			result.append(node)
	notify_nodes_filtered(result)
	
	