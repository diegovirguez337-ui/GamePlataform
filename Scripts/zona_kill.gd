extends Area2D

@onready var timer: Timer = $Timer



func _on_body_entered(body: Node2D) -> void:
	if body.name == "Player":
		var live = get_tree().current_scene.get_node("Live")
		live.perder_vida()
		if live.live > 0:
			body.velocity = Vector2.ZERO
			body.global_position = body.get_meta("spawn", body.global_position)

func _on_timer_timeout() -> void:
	get_tree().reload_current_scene()
