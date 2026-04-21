extends Control


func _on_start_pressed() -> void:
	get_tree().change_scene_to_packed(load("res://Scenes/Main/main.tscn"))


func _on_quit_pressed() -> void:
	get_tree().quit()
