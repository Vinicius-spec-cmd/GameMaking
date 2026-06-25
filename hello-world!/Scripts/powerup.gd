# Arquivo: powerup_speed.gd

extends Area2D

# sinal speed_collected criado já com o parâmetro body, que será 
# enviado junto ao sinal ao ser emitido, informando o nó que ouvir este sinal 
# todas as informações sobre o nó que entrou naquela área
signal speed_collected(body)

# Cria as variáveis que referenciam o nó de Partículas, Sprite2D e CollisionShape
@onready var particles: GPUParticles2D = $GPUParticles2D
@onready var sprite_2d: Sprite2D = $EnergyDrink
@onready var collision_shape_2d: CollisionShape2D = $CollisionShape2D

func _on_body_entered(body: Node2D) -> void:
		# recebe o próprio player como argumento, assim quem receber o sinal
		# tem acesso à todas as propriedades e métodos do player
	if body.name == "player":
		speed_collected.emit(body)  
	$EnergyDrink.visible = false
	collision_shape_2d.set_deferred("disabled", true)
	await particles.finished
	queue_free()
