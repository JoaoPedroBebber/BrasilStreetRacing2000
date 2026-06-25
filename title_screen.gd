extends Control

var playlist = [
	preload("res://musicas/Can_t-Get-Over-KASINO.ogg"),
	preload("res://musicas/Pitbull-Oye.ogg"),
]

var nomes = [
	"Cant Get Over",
	"Oye"
]


var musica_atual := 0	
var musica_ativa := true


func _ready() -> void:
	tocar_musica()


func tocar_musica():
	$MusicPlayer.stream = playlist[musica_atual]
	$MusicPlayer.play()
	$LabelMusica.text = nomes[musica_atual]


func proxima_musica():
	musica_atual += 1

	if musica_atual >= playlist.size():
		musica_atual = 0

	tocar_musica()


func musica_anterior():
	musica_atual -= 1

	if musica_atual < 0:
		musica_atual = playlist.size() - 1

	tocar_musica()


func _on_btn_proxima_pressed() -> void:
	proxima_musica()


func _on_btn_anterior_pressed() -> void:
	musica_anterior()


func _on_btn_volume_pressed() -> void:
	musica_ativa = !musica_ativa

	$MusicPlayer.stream_paused = !musica_ativa

	if musica_ativa:
		$HBoxContainer/BtnVolume.text = "🔊"
	else:
		$HBoxContainer/BtnVolume.text = "🔇"


# ===== SEU MENU NORMAL =====

func _on_start_pressed() -> void:
	get_tree().change_scene_to_file("res://garagem.tscn")

func _on_credits_pressed() -> void:
	$PopupCreditos.popup_centered()


func _on_quit_pressed() -> void:
	get_tree().quit()
