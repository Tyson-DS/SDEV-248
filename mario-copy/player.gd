extends CharacterBody2D

@onready var tilemap = get_parent()
@onready var money_tm = $"../money_blocks"
var money_scene = preload("res://money.tscn")
signal score_changed
signal life_changed
const SPEED = 300.0
const JUMP_VELOCITY = -650.0
const SLAM_VELOCITY = 800
var score = 0: set = set_score
var lives = 3
var is_invincible = false
var invincible_time = 1.0

func _physics_process(delta: float) -> void:
	# Gravity
	if not is_on_floor():
		velocity += get_gravity() * delta
		if Input.is_action_pressed("down"):
			velocity.y = SLAM_VELOCITY
		if position.y > 650:
			lives = 0
			lose_life()

	# Jump
	if Input.is_action_just_pressed("jump") and is_on_floor():
		velocity.y = JUMP_VELOCITY

	# Horizontal movement
	var direction := Input.get_axis("left", "right")
	if direction == -1:
		$Sprite2D.flip_h = true
	if direction == 1:
		$Sprite2D.flip_h = false
	if direction != 0:
		velocity.x = direction * SPEED
	else:
		velocity.x = move_toward(velocity.x, 0, SPEED)
	
	
	for i in get_slide_collision_count():
		var collision = get_slide_collision(i)
		var collider = collision.get_collider()
		if collider and collider.is_in_group("money_block"):
			if Input.is_action_pressed("down") or (collision.get_normal().y > 0 and Input.is_action_pressed("jump")):
				var world_pos = collision.get_position() - collision.get_normal() * 0.6
				var tile_pos = money_tm.local_to_map(money_tm.to_local(world_pos))
				spawn_money(tile_pos)
		if collider and collider.is_in_group("enemy"):
			lose_life()

	# Check the tile under the player

	move_and_slide()
	

func spawn_money(tile_pos) -> void:
	money_tm.set_cell(0, tile_pos, -1)
	var money = money_scene.instantiate()
	money.picked_up.connect(self._on_item_picked_up)
	var tile_local_pos = money_tm.map_to_local(tile_pos)
	var tile_size = Vector2(money_tm.tile_set.tile_size)
	money.global_position = money_tm.to_global(tile_local_pos + tile_size / 3)
	get_parent().add_child(money)
	
func _on_item_picked_up():
	score += 1
	
func set_score(value):
	score = value
	score_changed.emit(score)

func lose_life():
	if is_invincible:
		return
	
	lives -= 1
	life_changed.emit(lives)
	is_invincible = true
	#knock back
	velocity.y = -800
	if velocity.x >= 0:
		velocity.x = -600
	else:
		velocity.x = 600
	
	await get_tree().create_timer(invincible_time).timeout
	is_invincible = false

	if lives <= 0:
		GameState.result = "DIED"
		get_tree().change_scene_to_file("res://scenes.tscn")
		hide()
