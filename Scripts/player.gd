extends CharacterBody2D

const SPEED = 300.0
const JUMP_FORCE = -400.0

# Interação com orbs de gravidade
var is_being_pulled_by_orb = false

# Inércia aplicada
@export var acceleration = 400.00

@onready var animation := $AnimatedSprite2D

# Anula a gravidade global quando interage com um orbe de gravidade
func set_in_gravity_orb(is_in_orb: bool):
		is_being_pulled_by_orb = is_in_orb
		if is_in_orb:
			velocity.y = 0.0 
		
func _physics_process(delta: float) -> void:
	var direction = Input.get_axis("ui_left", "ui_right")

	# Gravidade sempre
	if not is_on_floor():
		velocity.y += get_gravity().y * delta

	# Movimento horizontal
	if not is_being_pulled_by_orb:
		
		# Altera o movimento quando esta no orbe gravitacional
		velocity.x = move_toward(velocity.x, direction * SPEED, acceleration * delta)

		# Atualiza a escala/flip da animação APENAS se houver input normal
		if direction != 0:
			animation.scale.x = direction
	else:
		# Lógica de pulso/atração: move para o centro da orbita
		velocity.x = move_toward(velocity.x, 0, SPEED)

	# Pulo
	if Input.is_action_just_pressed("ui_accept") and is_on_floor() and not is_being_pulled_by_orb:
		velocity.y = JUMP_FORCE
		


	move_and_slide()

	# Animações
	if not is_on_floor():
		animation.play("jump")
	elif not is_being_pulled_by_orb and direction != 0:
		animation.play("run")
	else:
		animation.play("idle")
		
#Confirmar todos os bugs
