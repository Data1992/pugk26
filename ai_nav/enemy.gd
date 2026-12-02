extends CharacterBody2D

const SPEED = 100.0

@onready var agent: NavigationAgent2D = $NavigationAgent2D
@export var target: Node2D

func _physics_process(delta: float) -> void:
	var distance = global_position.distance_to(target.global_position)
	if distance < 200:
		agent.target_position = target.global_position
	if not agent.is_navigation_finished():
		var target_position = agent.get_next_path_position()
		velocity = global_position.direction_to(target_position) * SPEED
		move_and_slide()
