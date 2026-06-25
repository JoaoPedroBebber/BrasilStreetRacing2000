extends Area2D

var ativado = false

func _ready():
	body_entered.connect(_on_body_entered)


func _on_body_entered(body):

	if ativado:
		return

	if body.name != "player":
		return

	ativado = true

	Global.corrida_atual += 1

	# 👉 ÚLTIMA CORRIDA = FIM DE JOGO
	if Global.corrida_atual > 5:

		Global.corrida_atual = 1

		var tela = get_tree().current_scene.get_node("FimJogo/TelaFimJogo")
		tela.visible = true

		get_tree().paused = true

	else:

		get_tree().reload_current_scene()
