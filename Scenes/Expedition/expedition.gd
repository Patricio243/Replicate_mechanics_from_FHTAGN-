class_name Expedition
extends CharacterBody2D

var SPEED:int = 5000
var target:InteractionArea = null
var is_mouse_inside:bool = false
var is_stoped:bool = false


func _physics_process(delta: float) -> void:
	if target == null:
		return
	
	if is_stoped:
		return
	
	var direction:Vector2 = (target.global_position - global_position).normalized()
	
	velocity = direction * SPEED * delta
	
	move_and_slide()


func _input(_event: InputEvent) -> void:
	if Input.is_mouse_button_pressed(MOUSE_BUTTON_LEFT) and is_mouse_inside:
		is_stoped = !is_stoped
	if Input.is_mouse_button_pressed(MOUSE_BUTTON_RIGHT) and is_mouse_inside:
		_dead()


func _on_stop_area_mouse_entered() -> void:
	is_mouse_inside = true


func _on_stop_area_mouse_exited() -> void:
	is_mouse_inside = false


func _on_stop_arrived_area_entered(area: Area2D) -> void:
	if area == target:
		is_stoped = true
		area.area_done = true
		area.modulate = Color.RED
		call_deferred("queue_free")
		var parent:ExpeditionManager = get_parent()
		parent.change_expedition_ui(+1)


func _dead():
	target.transition = false
	call_deferred("queue_free")
	var parent:ExpeditionManager = get_parent()
	parent.change_expedition_ui(+1)
