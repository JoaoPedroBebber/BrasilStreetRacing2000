extends TextureRect

@export var img_vermelha: Texture2D
@export var img_amarela: Texture2D
@export var img_verde: Texture2D

var player

func _ready():
	player = get_node("../../../player")
	
func _process(_delta):

	if player == null:
		return

	var rpm = player.rpm

	if rpm < 4000:
		texture = img_vermelha

	elif rpm < 5500:
		texture = img_amarela

	elif rpm <= 6000:
		texture = img_verde

	else:
		texture = img_vermelha
