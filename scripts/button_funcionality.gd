extends Control

const CAFE = preload("uid://b6502lsoan4ak")



func _on_play_button_pressed() -> void:
	get_tree().change_scene_to_packed(CAFE)


func _on_exit_button_pressed() -> void:
	get_tree().quit()
