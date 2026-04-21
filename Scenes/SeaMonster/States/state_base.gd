class_name States
extends Node2D


var current_state_active:bool = false:
	set(value):
		current_state_active = value
		_current_state_active(current_state_active)

var monster_parent:Ruka_IK #SeaMonster
var body_parts:Array[InteractionArea]


func _ready() -> void:
	monster_parent = get_parent()
	
	body_parts.assign(GameManager.get_class_children(self, InteractionArea))


func _current_state_active(value:bool):
	visible = value
	
	for part in body_parts:
		part.monitoring = value
		part.visible = value


func check_bodypart_left():
	for part in body_parts:
		if part.area_done == false:
			return
	
	if monster_parent.STATES.size() > int(monster_parent.current_state) + 1:
		monster_parent.current_state = monster_parent.STATES.values()[int(monster_parent.current_state) + 1]
	else:
		get_tree().change_scene_to_packed(load("res://Scenes/Win/win.tscn"))
