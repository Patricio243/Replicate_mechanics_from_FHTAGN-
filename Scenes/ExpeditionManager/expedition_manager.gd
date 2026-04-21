class_name ExpeditionManager
extends Node2D

const EXPEDITION = preload("uid://blf7jb0ibjt1q")
var can_create_expedition:bool = true

func _ready() -> void:
	#$"../SeaMonster".send_expedition.connect(_send_expedition_to)
	$"../Ruka IK".send_expedition.connect(_send_expedition_to)


func _send_expedition_to(interaction_area:InteractionArea):
	if !can_create_expedition:
		printerr("Can't create an expedition")
		return
	
	var node:Expedition = EXPEDITION.instantiate()
	add_child(node)
	node.global_position = $"../Spawn".global_position
	node.target = interaction_area
	change_expedition_ui(-1)


func change_expedition_ui(value:int):
	$"../UIManager"._change_expedition(value)
