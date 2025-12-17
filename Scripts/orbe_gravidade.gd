extends Area2D

# Força de atração base.
@export var attraction_force: float = 400.0
# Raio de influência (para cálculo da força decrescente). 
# A força será mais forte quanto mais perto de 0 a distância chegar.
@export var influence_radius: float = 90.0 

var bodies_in_area: Array[CharacterBody2D] = []

func _ready() -> void:
	#Certificar-se de que o Area2D está monitorando.
	monitoring = true 


# Chamado quando um corpo (CharacterBody2D, RigidBody2D) entra na área
func _on_body_shape_entered(body_rid: RID, body: Node2D, body_shape_index: int, local_shape_index: int) -> void:
	# Verifica se o corpo é um CharacterBody2D e adiciona à lista
	if body is CharacterBody2D and not bodies_in_area.has(body):
		bodies_in_area.append(body)


# Chamado quando um corpo (CharacterBody2D, RigidBody2D) sai da área
func _on_body_shape_exited(body_rid: RID, body: Node2D, body_shape_index: int, local_shape_index: int) -> void:
	if body is CharacterBody2D:
		bodies_in_area.erase(body)


func _physics_process(delta: float) -> void:
	var orb_center: Vector2 = global_position
	
	for body in bodies_in_area:
		
		if body is CharacterBody2D:
			
			# 1. Vetor de Direção (X e Y)
			var direction_to_center: Vector2 = (orb_center - body.global_position)
			
			# 2. Distância
			var distance: float = direction_to_center.length()
			
			# 3. Força Decrescente (Fica mais forte perto do centro, mas evita divisão por zero)
			# A força é inversamente proporcional à distância (ou distância ao quadrado)
			var force_magnitude: float
			
			if distance > 1.0: # Evita aplicar força máxima ou divisão por zero no centro
				force_magnitude = attraction_force * (1.0 / distance * 2) * influence_radius
			else:
				# Força máxima no centro
				force_magnitude = attraction_force 
				
			# Aplicação da Força (X e Y)
			# Normaliza o vetor de direção e multiplica pela magnitude da força
			body.velocity += direction_to_center.normalized() * force_magnitude * delta
