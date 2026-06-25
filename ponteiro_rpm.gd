extends Sprite2D

var player

func _ready():
	player = get_node("../../../player")

func _process(_delta):

	if player == null:
		return

	var rpm_percent = clamp(
		player.rpm / player.max_rpm,
		0.0,
		1.0
	)

	rotation_degrees = -120 + (240 * rpm_percent)
