extends CharacterBody2D

@export var velocidade: float = 70.0

@onready var anim: AnimatedSprite2D = $AnimatedSprite2D


func _physics_process(_delta: float) -> void:
	var direcao := Input.get_vector("left", "right", "up", "down")
	var fator_corrida := 1.5 if Input.is_action_pressed("run") else 1.0

	velocity = direcao * velocidade * fator_corrida
	anim.speed_scale = fator_corrida
	move_and_slide()

	if direcao == Vector2.ZERO:
		anim.stop()
		return

	if abs(direcao.x) > abs(direcao.y):
		if direcao.x > 0:
			anim.play("direita")
		else:
			anim.play("esquerda")
	else:
		if direcao.y > 0:
			anim.play("baixo")
		else:
			anim.play("cima")
