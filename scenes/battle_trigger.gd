extends Area2D

const BATTLE_SCENE_PATH = "res://scenes/battle.tscn"

var battle_started := false


func _ready() -> void:
	body_entered.connect(_on_body_entered)


func _on_body_entered(body: Node2D) -> void:
	if battle_started:
		return
	
	if body.name != "Player":
		return
	
	battle_started = true
	get_tree().change_scene_to_file(BATTLE_SCENE_PATH)
