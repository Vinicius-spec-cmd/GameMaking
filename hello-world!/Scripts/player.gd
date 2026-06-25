extends CharacterBody2D

var SPEED = 320.0
const JUMP_VELOCITY = -300.00
var SPEED_BOOST = 800.0    
const BOOST_DURATION = 5.0
var boosted = false

@onready var animated_sprite_2d: AnimatedSprite2D = $AnimatedSprite2D
@onready var posicao_inicial: Marker2D = $"../PosicaoInicial"
@onready var hud: CanvasLayer = $"../HUD"

func _physics_process(delta: float) -> void:
	# Add the gravity.
	if not is_on_floor():
		velocity += get_gravity() * delta
		
	# Handle jump.
	if Input.is_action_just_pressed("jump") and is_on_floor():
		velocity.y = JUMP_VELOCITY

	# Get the input direction and handle the movement/deceleration.
	var direction := Input.get_axis("left", "right")
	
	# Inverte o sprite
	if direction > 0:
		animated_sprite_2d.flip_h = false
	elif direction < 0:
		animated_sprite_2d.flip_h = true
	
	# Altera a animação
	if is_on_floor():	
		if direction == 0:
			animated_sprite_2d.play("idle")
		else:
			animated_sprite_2d.play("walk")
	else:
		animated_sprite_2d.play("jump")
	
	# Apply movement
	if direction:
		velocity.x = direction * SPEED
	else:
		velocity.x = move_toward(velocity.x, 0, SPEED)

	move_and_slide()


func tomar_dano(dano:int) -> void:
	GameManager.vidas -= dano
	if GameManager.vidas <= 0:
		# ao invés de printar "Game Over" no Output, 
		# levaremos para a cena de Game Over
		get_tree().change_scene_to_file("res://scenes/game_over.tscn")
	else:
		respawn()
	hud.atualizar_vidas()

func respawn() -> void:
	position = posicao_inicial.position





func apply_speed_boost():
	if boosted:
		boosted = true
		SPEED = SPEED_BOOST
		await get_tree().create_timer(BOOST_DURATION).timeout
		boosted = false
		return 
		



func _on_powerup_speed_speed_collected(body: Variant) -> void:
	if body.has_method("apply_speed_boost"):
		body.apply_speed_boost()



func die():
	tomar_dano(1)


func _on_area_2d_body_entered(body: Node2D) -> void:
	pass # Replace with function body.


func _on_tpmainland_body_entered(body: Node2D) -> void:
	pass # Replace with function body.


func _on_powerup_body_entered(body: Node2D) -> void:
	pass # Replace with function body.


func _on_powerup_speed_collected(body: Variant) -> void:
	pass # Replace with function body.
