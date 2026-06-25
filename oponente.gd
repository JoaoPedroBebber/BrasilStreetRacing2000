extends CharacterBody2D

var velocidades = [
	100.0, # Corrida 1
	120.0, # Corrida 2
	140.0, # Corrida 3
	160.0, # Corrida 4
	180.0  # Corrida 5
]

var speed = 0.0
var acceleration = 90.0
var max_speed = 100.0

var corrida_iniciada = false
var tempo_largada = 3.0


func _ready():
	# Ajusta velocidade conforme a corrida atual
	if Global.corrida_atual >= 1 and Global.corrida_atual <= velocidades.size():
		max_speed = velocidades[Global.corrida_atual - 1]


func _physics_process(delta: float) -> void:

	# Espera a largada
	if not corrida_iniciada:

		tempo_largada -= delta

		if tempo_largada <= 0:
			corrida_iniciada = true
			print("Oponente largou!")

		return

	# Aceleração
	speed += acceleration * delta

	if speed > max_speed:
		speed = max_speed

	# Movimento
	velocity.x = speed
	velocity.y = 0

	move_and_slide()
