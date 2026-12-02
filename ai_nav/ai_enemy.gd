extends CharacterBody2D

# Laufgeschwindigkeit des Gegners
const SPEED = 150.0
# Minimale, um die Zielposition neu zu bestimmen
const MIN_DISTANCE = 200.0

@export var target: Node2D
@onready var nav_agent: NavigationAgent2D = $NavigationAgent2D

func _ready() -> void:
	nav_agent.velocity_computed.connect(Callable(_on_velocity_computed))
	nav_agent.navigation_finished.connect(Callable(_on_navigation_finished))

func _physics_process(_delta: float) -> void:
	# Agent mit der Position des Nutzers bekannt machen, kann
	# ggf. für spezielle Anwendungen auch nur unter bestimmten Voraussetzungen
	# passieren (z.B. innerhalb einer bestimmten Reichweite oder nur, wenn der
	# durch den Agenten verkörperte "Gegner" bestimmte Gegenstände und/oder
	# Fähigkeiten besitzt)
	var distance = global_position.distance_to(target.global_position)
	if distance > MIN_DISTANCE:
		nav_agent.target_position = target.global_position
	# Wenn die Navigation abgeschlossen ist, keine weiteren Bewegungen
	# ausführen, dies verhindert "zappelnde" Agenten
	if not nav_agent.is_navigation_finished():
		# Den nächsten erreichbaren Punkt ermitteln und die Bewegung
		# des Agenten in diese Richtung ausrichten
		var target_to = nav_agent.get_next_path_position()
		var target_velocity = global_position.direction_to(target_to) * SPEED
		# Auszug aus der Godot-Dokumentation:
		# "Agent avoidance helps to prevent direct collision with other 
		# agents or moving obstacles while the agents still follow their 
		# original velocity as best as possible."
		# Wenn dieser Modus aktiviert ist, z.B. für mehrere Agenten, die sich
		# ausweichen sollen, die Velocity zuerst am Agenten setzen, der finale
		# Wert wird erst durch das Navigation-System ermittelt. Ohne diesen
		# Modus kann direkt der Wert angewendet werden
		if nav_agent.avoidance_enabled:
			nav_agent.velocity = target_velocity
		else:
			_on_velocity_computed(target_velocity)

func _on_velocity_computed(new_velocity: Vector2) -> void:
	# Errechnete Geschwindigkeit an den CharacterBody2D weitergeben
	# und anwenden
	velocity = new_velocity
	move_and_slide()
	
func _on_navigation_finished() -> void:
	pass
