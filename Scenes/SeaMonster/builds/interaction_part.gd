class_name InteractionArea
extends Area2D

@onready var simbol: Sprite2D = $Simbol

var is_mouse_inside:bool = false
var parent:States = null
var transition:bool = false
var area_done:bool = false:
	set(value):
		area_done = value
		parent.check_bodypart_left()

func _ready() -> void:
	parent = get_parent()
	simbol.hide()


func _on_mouse_entered() -> void:
	is_mouse_inside = true


func _on_mouse_exited() -> void:
	is_mouse_inside = false


func _input(_event: InputEvent) -> void:
	if Input.is_mouse_button_pressed(MOUSE_BUTTON_LEFT) and is_mouse_inside and !area_done and !transition and $"../../../ExpeditionManager".can_create_expedition:
		parent.monster_parent.active_signal_expedition(self)
		simbol.show()
		transition = true
