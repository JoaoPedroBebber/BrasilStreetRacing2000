extends CharacterBody2D

var speed = 0.0
var acceleration = 120.0
var deceleration = 200.0

var rpm = 1000.0
var max_rpm = 6000.0
var min_rpm = 1000.0

var gear = 1
var max_gears = 4

var gear_speed_limits = [0, 50, 100, 150, 200]

# --- IA ---
var shift_cooldown = 0.0

# chance de fazer coisa certa
var skill = 0.7 # 70% de chance de acertar

func _physics_process(delta):

	# sempre acelera (IA raiz)
	speed += acceleration * delta
	rpm += 1800 * delta

	speed = max(speed, 0)
	rpm = clamp(rpm, min_rpm, max_rpm)

	# limitar por marcha
	var max_gear_speed = gear_speed_limits[gear]
	if speed > max_gear_speed:
		speed = max_gear_speed

	# cooldown pra não trocar igual maluco
	if shift_cooldown > 0:
		shift_cooldown -= delta
	else:
		try_shift()

	velocity.x = speed
	move_and_slide()

	print("RIVAL -> RPM:", int(rpm), " Gear:", gear)


func try_shift():
	if gear >= max_gears:
		return

	var roll = randf()

	# --- IA decide o que fazer ---
	if roll < skill:
		# tenta trocar certo (perto de 5000 rpm)
		if rpm > 4500:
			shift_up()
	else:
		# erro: troca cedo ou tarde
		if randf() < 0.5:
			# cedo
			if rpm > 2500:
				shift_up()
		else:
			# tarde
			if rpm > 5800:
				shift_up()

	shift_cooldown = 0.5


func shift_up():
	gear += 1
	rpm -= 800
	rpm = clamp(rpm, min_rpm, max_rpm)
	print("Rival trocou marcha")
