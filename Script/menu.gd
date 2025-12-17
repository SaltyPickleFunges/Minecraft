extends VBoxContainer

const WORLD = preload("uid://cvnowh4sdmc5l")

func _on_new_game_button_pressed() -> void:
	get_tree().change_scene_to_packed(WORLD)


func _on_quit_button_pressed() -> void:
	get_tree().quit()
