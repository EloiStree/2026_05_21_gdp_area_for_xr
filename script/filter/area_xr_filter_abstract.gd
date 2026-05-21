class_name AreaXrFilterAbstract
extends Node

signal on_filtered_nodes(nodes:Array[Node])

@export var last_notify_nodes:Array[Node]

func push_in_nodes(nodes:Array[Node]):
	pass

func notify_nodes_filtered(nodes:Array[Node]):
	if nodes==null:
		nodes=[]
	last_notify_nodes = nodes
	on_filtered_nodes.emit(nodes)
