extends CanvasLayer


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

func update_lives(value):
	$HBoxContainer/lifes.text = "lives: " + str(value)

func update_score(value) -> void:
	$HBoxContainer/score.text = "Score: " + str(value)
