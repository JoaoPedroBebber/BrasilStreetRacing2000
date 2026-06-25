extends CanvasLayer

@onready var player = get_parent().get_node("Player")

@onready var rpm_label = $RPM
@onready var speed_label = $Velocidade
@onready var gear_label = $Marcha

func _process(delta):

	if player == null:
		return

	rpm_label.text = "RPM: " + str(int(player.rpm))
	speed_label.text = "VEL: " + str(int(player.speed))
	gear_label.text = "MARCHA: " + str(player.gear)
