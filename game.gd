extends Node2D

@onready var menu = get_tree().current_scene.find_child("VBoxChegada", true, false)

var carros = [
	preload("res://carros/EscortXR3.png"),
	preload("res://carros/fusca.png"),
	preload("res://carros/GolGTI.png"),
	preload("res://carros/KadettGSI.png"),
	preload("res://carros/Opala.png"),
	preload("res://carros/UnoTurbo.png")
]

var pistas = [
	preload("res://cenario/pista1.png"),
	preload("res://cenario/pista2.png"),
	preload("res://cenario/pista3.png"),
	preload("res://cenario/pista4.png")
]

func _ready():

	Global.corrida_iniciada = false
	
	if menu:
		menu.visible = false
	else:
		print("MENU NÃO ENCONTRADO")

	randomize()

	# Carro do jogador
	$player/Sprite2D.texture = carros[Global.carro_selecionado]

	# Carro aleatório do rival (diferente do jogador)
	var rival = Global.carro_selecionado

	while rival == Global.carro_selecionado:
		rival = randi() % carros.size()

	$oponente/Sprite2D.texture = carros[rival]

	# Pista escolhida
	var pista = pistas[Global.pista_selecionada]

	$Pista1.texture = pista
	$Pista2.texture = pista
	$Pista3.texture = pista


func _on_btn_sair_pressed() -> void:
	pass # Replace with function body.


func _on_btn_proxima_corrida_pressed() -> void:
	pass # Replace with function body.
