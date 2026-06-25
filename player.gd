extends CharacterBody2D
@onready var ponteiro_rpm = $"../CanvasLayer/painel/ponteiroRPM"

# --- CONFIG ---
var speed = 0.0
var acceleration = 120.0

# --- LARGADA ---
var corrida_iniciada = false
var tempo_largada = 3.0

# --- RPM / MARCHAS ---
var rpm = 1000.0
var max_rpm = 6000.0
var min_rpm = 1000.0

var gear = 1
var max_gears = 4

# velocidade máxima por marcha
var gear_speed_limits = [0, 50, 100, 150, 200]

# --- SISTEMA DE SHIFT ---
var shift_bonus = 1.0
var shift_timer = 0.0

var perfect_min = 4000
var perfect_max = 5500


func _physics_process(delta: float) -> void:

	# --- CONTAGEM DA LARGADA ---
	if not corrida_iniciada:

		tempo_largada -= delta

		if tempo_largada <= 0:
			corrida_iniciada = true
			print("VAI!")

		return

	# --- ATUALIZA BONUS ---
	if shift_timer > 0:
		shift_timer -= delta
	else:
		shift_bonus = 1.0

	# --- ACELERA SOZINHO ---
	speed += acceleration * shift_bonus * delta
	rpm += 1800 * delta

	# --- LIMITA RPM ---
	if rpm >= max_rpm:
		rpm = max_rpm
		speed -= 100 * delta
		print("CORTA GIRO")

	speed = max(speed, 0)
	rpm = clamp(rpm, min_rpm, max_rpm)

	# --- LIMITAR VELOCIDADE POR MARCHA ---
	var max_gear_speed = gear_speed_limits[gear]

	if speed > max_gear_speed:
		speed = max_gear_speed

	# --- TROCA DE MARCHA ---
	if Input.is_action_just_pressed("ui_up"):
		shift_up()

	velocity.x = speed
	move_and_slide()

	print(
		"RPM:", int(rpm),
		" | Marcha:", gear,
		" | Vel:", int(speed),
		" | Bonus:", shift_bonus
	)


func shift_up():

	if gear < max_gears:

		# PERFECT SHIFT
		if rpm >= perfect_min and rpm <= perfect_max:

			shift_bonus = 1.5
			shift_timer = 1.0

			print("PERFECT SHIFT")

		# TROCOU CEDO
		elif rpm < perfect_min:

			shift_bonus = 0.5
			shift_timer = 1.5

			print("Troca cedo - manco")

		# TROCOU TARDE
		else:

			shift_bonus = 1.0

			print("Troca tardia")

		gear += 1

		# QUEDA DE RPM
		rpm -= 800
		rpm = clamp(rpm, min_rpm, max_rpm)
		
