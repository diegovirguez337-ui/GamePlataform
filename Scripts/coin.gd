extends Area2D




func _on_body_entered(body: Node2D) -> void:
	if body.name == "Player":
		$coin.play()
		$CollisionShape2D.set_deferred("disabled", true)
		$AnimatedSprite2D.hide()
		await $coin.finished
		queue_free()
