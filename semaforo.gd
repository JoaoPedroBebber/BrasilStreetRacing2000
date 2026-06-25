extends TextureRect

var tempo := 0.0

var vermelho = preload("res://cenario/semaforoVermelho.png")
var amarelo = preload("res://cenario/semaforoAmarelo.png")
var verde = preload("res://cenario/semaforoVerde.png")


func _ready():

	Global.corrida_iniciada = false

	texture = vermelho


func _process(delta):

	tempo += delta

	if tempo < 1:

		texture = vermelho

	elif tempo < 2:

		texture = amarelo

	elif tempo < 3:

		texture = verde

	else:

		Global.corrida_iniciada = true

		queue_free()
