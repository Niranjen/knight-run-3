extends Node

var score = 0
@onready var score_lable: Label = $Score_Lable

func add_point():
	score += 1
	print ("score")
	score_lable.text = "Yipee...you collected " + str(score) + " coins."
	 
	
