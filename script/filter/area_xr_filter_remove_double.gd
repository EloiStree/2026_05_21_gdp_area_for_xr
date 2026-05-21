class_name AreaXrFilterRemoveDouble
extends AreaXrFilterAbstract



func push_in_nodes(nodes:Array[Node]):
    var result:Array[Node] = []
    for node in nodes:
        if not node in result:
            result.append(node)
    notify_nodes_filtered(result)