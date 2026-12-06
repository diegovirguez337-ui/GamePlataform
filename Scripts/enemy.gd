extends CharacterBody2D

var health = 1
const SPEED = 40.0
var direction = 1
var muerto = false

func _ready() -> void:
	$AnimatedSprite2D.play("walk")


func _physics_process(delta: float) -> void:
	if not is_on_floor():
		velocity += get_gravity() * delta

	if muerto:
		velocity.x = 0
		move_and_slide()
		return

	if $WallDetector.is_colliding():
		direction *= -1
		$WallDetector.target_position.x *= -1
		$AnimatedSprite2D.flip_h = direction < 0

	velocity.x = direction * SPEED
	move_and_slide()
	
func _on_hit_area_body_entered(body: Node2D) -> void:
	if body.name != "Player":
		return

	print("jugador y: ", body.global_position.y, " enemigo y: ", global_position.y)

	if body.global_position.y < global_position.y - 10:		# El jugador pisó al enemigo
		body.velocity.y = -250
		recibir_dano()
	else:
		get_tree().current_scene.get_node("Live").perder_vida()
		$HitArea.set_deferred("monitoring", false)
		await get_tree().create_timer(1.0).timeout
		if not is_inside_tree():
			return
		$HitArea.set_deferred("monitoring", true)

func recibir_dano() -> void:
	flash()
	health -= 1
	if health <= 0:
		muerto = true
		$KillSound.play()
		$HitArea.set_deferred("monitoring", false)
		$CollisionShape2D.set_deferred("disabled", true)
		$AnimatedSprite2D.play("die")
		await $AnimatedSprite2D.animation_finished
		if $KillSound.playing:
			await $KillSound.finished
		queue_free()

func flash() -> void:
	var mat = $AnimatedSprite2D.material as ShaderMaterial
	mat.set_shader_parameter("flash_amount", 1.0)
	await get_tree().create_timer(0.1).timeout
	mat.set_shader_parameter("flash_amount", 0.0)
