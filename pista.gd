extends Control

var pistas = [
	{
		"nome": "Quebrada",
		"imagem": preload("res://cenario/pista1.png")
	},
	{
		"nome": "Rodovia",
		"imagem": preload("res://cenario/pista2.png")
	},
	{
		"nome": "Centro",
		"imagem": preload("res://cenario/pista3.png")
	},
	{
		"nome": "Autódromo",
		"imagem": preload("res://cenario/pista4.png")
	}
]

var pista_atual := 0


func _ready() -> void:
	atualizar_pista()


func atualizar_pista() -> void:
	$pista.texture = pistas[pista_atual]["imagem"]
	$nomePista.text = pistas[pista_atual]["nome"]


func _on_btn_proximo_pressed() -> void:
	pista_atual = (pista_atual + 1) % pistas.size()
	atualizar_pista()


func _on_btn_anterior_pressed() -> void:
	pista_atual -= 1

	if pista_atual < 0:
		pista_atual = pistas.size() - 1

	atualizar_pista()


func _on_btn_selecionar_pressed() -> void:
	Global.pista_selecionada = pista_atual
	get_tree().change_scene_to_file("res://game.tscn")


func _on_btn_garagem_pressed() -> void:
	get_tree().change_scene_to_file("res://Garagem.tscn")


func _on_btn_menu_pressed() -> void:
	get_tree().change_scene_to_file("res://Garagem.tscn")
