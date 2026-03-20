extends CharacterBody2D

@export var speed: float = 100
@export var gravity: float = 1200

var direction := -1
var is_dead := false
var turn_timer := 0.0
var turn_delay := 0.15

@onready var head_area = $Area2D
@onready var ground_check = $groundcheck

func _ready():
	head_area.body_entered.connect(_on_head_hit)

func _physics_process(delta):
	if is_dead:
		return
	if not is_on_floor():
		velocity.y += gravity * delta
	velocity.x = direction * speed
	# Turn around if hitting wall
	turn_timer -= delta
	if turn_timer <= 0:
		if is_on_wall() or not ground_check.is_colliding():
			flip()
			turn_timer = turn_delay

	move_and_slide()

func _on_head_hit(body):
	if is_dead:
		return

	if body.is_in_group("player"):
		die()
		body.velocity.y = -400  
		

func die():
	is_dead = true
	velocity = Vector2.ZERO
	queue_free()
	
func flip():
	direction *= -1
	scale.x *= -1
	ground_check.position.x *= -1
