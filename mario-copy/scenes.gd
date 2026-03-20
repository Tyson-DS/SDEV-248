extends CanvasLayer
@onready var title = $VBoxContainer/title
@onready var message = $VBoxContainer/message
@onready var sButton = $VBoxContainer/Button
var state = ""
enum {MENU, DIED, WON, LOST}
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	match GameState.result:
		"MENU":
			menu()
		"DIED":
			died()
		"WON":
			won()
		"LOST":
			lost()


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
	
	

func menu():
	title.text = "Pig Pound Breakout"
	message.text = "The city used to belong to the streets—engines roaring, 
	tires screaming, freedom around every corner—until the crackdown hit. The 
	pigs rolled in with new laws and zero tolerance, sweeping up bikes and riders 
	alike and filling impound lots overnight. And they took yours too—your bike, your 
	build, your pride—locked away behind cold fences like it meant nothing. But they didn’t
	 take your will. Word on the street is the impound clerk can be “convinced” to look the 
	other way—for the right price. So tonight, you’re hitting the streets, stacking cash however 
	you can, dodging patrols and stomping pigs, all to buy your way back in. The city is crawling 
	with cops, every block watched, every alley risky—but they forgot one thing: you’re not just trying
	 to escape… you’re coming back for what’s yours."
	sButton.text = "Start"

func died():
	title.text = "You got caught"
	message.text = "You didn’t make it. The pigs caught up before you could get away, sirens closing in 
	as they shut you down and dragged you off the street. Your shot at getting your bike back is gone—for
	 now—but the impound still has what’s yours. Shake it off, hit the streets again, and come back stronger."
	sButton.text = "Restart"

func won():
	title.text = "YOU ESCAPE"
	message.text = "You pulled it off. Cash in hand and heat on your back, you made it to the impound and 
	paid your way in before the pigs could stop you. Your bike is finally back where it belongs—under you, 
	engine roaring, ready to tear through the streets again. You ride out into the night, the moon glowing 
	above the city, and this time, no one’s taking it from you."
	sButton.text = "Restart"
	
func lost(): 
	title.text = "You lost"
	message.text = "You made it to the impound, cash in hand—but it’s not enough. The clerk barely looks at 
	you before shaking their head, and just like that, your bike stays locked behind the fence. So close, but 
	not close enough. If you want it back, you’re going to have to hit the streets again and earn every last 
	dollar."
	sButton.text = "Restart"



func _on_button_pressed() -> void:
		get_tree().change_scene_to_file("res://Main.tscn")
