extends CharacterBody2D

# Laufgeschwindigkeit des Spielers
const SPEED = 300.0

func _physics_process(_delta: float) -> void:
	# Laufrichtung aus Eingaben bilden (-X +X -Y +Y)
	var direction := Input.get_vector("move_left", "move_right", "move_up", "move_down")
	if direction:
		# Geschwindigkeit in Richtung der Eingabe anwenden
		velocity = direction * SPEED
	else:
		# Ohne Eingabe bremst der Charakter langsam aus
		velocity = velocity.move_toward(Vector2.ZERO, SPEED / 10)
	move_and_slide()
