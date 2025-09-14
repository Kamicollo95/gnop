extends Node2D

var onePlayGame = load("res://Data/Scenes/OnePlayerGame.tscn")

var twoPlayGame = load("res://Data/Scenes/TwoPlayerGame.tscn")


func _PlayEasy() -> void:
	var gameInstance = onePlayGame.instantiate()
	GlobalVar.difficulty = 0.5
	add_child(gameInstance,true)


func _PlayReg() -> void:
	var gameInstance = onePlayGame.instantiate()
	GlobalVar.difficulty = 1
	add_child(gameInstance,true)


func _PlayHard() -> void:
	var gameInstance = onePlayGame.instantiate()
	GlobalVar.difficulty = 2
	add_child(gameInstance,true)


func _playTwoPlayer() -> void:
	var gameInstance = twoPlayGame.instantiate()
	add_child(gameInstance,true)
