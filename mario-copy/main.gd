extends Node2D

@onready var tilemap = $TileMap
@onready var money_tm = $money_blocks
@onready var hud_score = $HUD/HBoxContainer/score

var money_scene = preload("res://money.tscn")
var score = 0

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func _on_area_2d_body_entered(body: Node2D) -> void:
	if score >= 15:
		GameState.result = "WON"
		get_tree().change_scene_to_file("res://scenes.tscn")
	else:
		GameState.result = "LOST"
		get_tree().change_scene_to_file("res://scenes.tscn")


func _on_character_body_2d_score_changed(value) -> void:
	score = value
