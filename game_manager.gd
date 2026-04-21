extends Node


func get_class_children(parent: Node, class_type: Variant) -> Array:
	var result: Array = []
	for child in parent.get_children():
		if is_instance_of(child, class_type):
			result.append(child)
	return result
