class_name UIManager
extends CanvasLayer

var expeditions:Array[TextureRect] = []
var cnt_expeditions:int 

func _ready() -> void:
	$ProgressBar/SleepyTimer.wait_time = randi_range(2,9)
	expeditions.assign(GameManager.get_class_children($HBoxContainer,TextureRect))
	
	cnt_expeditions = expeditions.size()


func _change_expedition(inc_dec:int):
	if expeditions.has(null):
		return
	
	cnt_expeditions += inc_dec
	cnt_expeditions = clamp(cnt_expeditions, 0, expeditions.size())
	
	for i in range(expeditions.size()):
		expeditions[i].visible = i < cnt_expeditions
	
	$"../ExpeditionManager".can_create_expedition = (cnt_expeditions > 0)


func _on_sleepy_timer_timeout() -> void:
	animate_progressbar()
	$ProgressBar/SleepyTimer.wait_time = randi_range(2,9)


func animate_progressbar():
	var target_value = $ProgressBar.value - randi_range(5, 15)
	var tween = create_tween()
	tween.tween_property($ProgressBar, "value", target_value, 0.5) # 0.5 segundos


func _on_progress_bar_value_changed(value: float) -> void:
	if value <= $ProgressBar.min_value:
		get_tree().change_scene_to_packed(load("res://Scenes/Game Over/game_over.tscn"))
