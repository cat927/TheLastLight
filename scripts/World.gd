# Programer: Lucky
# Last updated 12/3/2026

extends Node2D

@onready var UI = $UI
@onready var game = $"."

func _ready():
	var starting_enemies = [['moth', 500, 0, 'base'], ['moth', -200, 0, 'base']]
	#var starting_enemies = []
	#for i in range(randi_range(4, 8)):
	#	starting_enemies.append(['moth', randi_range(500, 1000) * (randi_range(0, 1) - 0.5) * 2, randi_range(500, 1000) * (randi_range(0, 1) - 0.5) * 2, 'base'])
	for i in range(4):
		var heart = preload("res://UI/heart/heart.tscn").instantiate()
		heart.get_node("AnimatedSprite2D").healthID = i
		UI.add_child(heart)
	for i in range(starting_enemies.size()):
		var enemy = starting_enemies[i-1]
		global.spawn_enemy(enemy[0], enemy[1], enemy[2], enemy[3])
