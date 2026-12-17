extends Node

var golds = 0

@onready var game_ux: CanvasLayer = %GameUX

var goldScore: Label

func add_gold():
	golds += 1
	print(golds)
	
	if goldScore == null:
		goldScore = game_ux.get_node_or_null("GoldScore")
	
	if goldScore != null:	
		goldScore.text = "Gold " + str(golds)
	
