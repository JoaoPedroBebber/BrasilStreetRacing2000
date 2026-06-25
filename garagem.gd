extends Control

var carros = [
	{
		"nome": "Escort XR3",
		"imagem": preload("res://carros/EscortXR3.png")
	},
	{
		"nome": "Fusca",
		"imagem": preload("res://carros/fusca.png")
	},
	{
		"nome": "Gol GTI",
		"imagem": preload("res://carros/GolGTI.png")
	},
	{
		"nome": "Kadett GSI",
		"imagem": preload("res://carros/KadettGSI.png")
	},
	{
		"nome": "Opala",
		"imagem": preload("res://carros/Opala.png")
	},
	{
		"nome": "Uno Turbo",
		"imagem": preload("res://carros/UnoTurbo.png")
	}
]

var carro_atual := 0

func _ready() -> void:
	atualizar_carro()

func atualizar_carro() -> void:
	$carro.texture = carros[carro_atual]["imagem"]
	$nomeCarro.text = carros[carro_atual]["nome"]

func _on_btn_proximo_pressed() -> void:
	carro_atual = (carro_atual + 1) % carros.size()
	atualizar_carro()

func _on_btn_anterior_pressed() -> void:
	carro_atual -= 1

	if carro_atual < 0:
		carro_atual = carros.size() - 1

	atualizar_carro()

func _on_btn_selecionar_pressed() -> void:
	Global.carro_selecionado = carro_atual
	get_tree().change_scene_to_file("res://SelecaoPista.tscn")


func _on_btn_menu_pressed() -> void:
	get_tree().change_scene_to_file("res://title_screen.tscn")
