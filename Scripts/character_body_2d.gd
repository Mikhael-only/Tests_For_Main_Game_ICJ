extends CharacterBody2D

const SPEED = 200.0
const JUMP_FORCE = -400.0

@onready var animation := $AnimatedSprite2D

func _physics_process(delta: float) -> void:
	# Gravidade sempre
	if not is_on_floor():
		velocity.y += get_gravity().y * delta

	# Input horizontal
	var direction := Input.get_axis("ui_left", "ui_right")
	if direction != 0:
		velocity.x = direction * SPEED
		animation.scale.x = direction
	else:
		velocity.x = move_toward(velocity.x, 0, SPEED)

	# Pulo
	if Input.is_action_just_pressed("ui_accept") and is_on_floor():
		velocity.y = JUMP_FORCE

	# Movimento (ATUALIZA O ESTADO DO CHÃO AQUI)
	move_and_slide()

	# Animações (AGORA o is_on_floor() é confiável, sempre lembrar que em animações ele sempre tem que ser depois do Move_and_slide)
	if not is_on_floor():
		animation.play("jump")
	elif direction != 0:
		animation.play("run")
	else:
		animation.play("idle")

# concertar a inercia dos pulos (nao deve continuar andando no ar se n tem mais impulso, entao a gravidade assume, so se movimentando no eixo y)
# 
