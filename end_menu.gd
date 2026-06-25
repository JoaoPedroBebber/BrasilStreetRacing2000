extends Control

func _on_btn_proxima_corrida_pressed():

	get_tree().paused = false

	Global.corrida_atual += 1

	if Global.corrida_atual > 5:
		Global.corrida_atual = 1

	get_tree().reload_current_scene()


func _on_btn_sair_pressed():

	get_tree().paused = false

	get_tree().change_scene_to_file("res://Garagem.tscn")
