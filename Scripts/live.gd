extends CanvasLayer

var live = 3

func _ready():
	actualizar_texto()

func perder_vida():
	live -= 1
	actualizar_texto()
	if live <= 0:
		get_tree().reload_current_scene.call_deferred()
		
func actualizar_texto():
	$CountLives.text = "Vidas: " + str(live)
	
	
