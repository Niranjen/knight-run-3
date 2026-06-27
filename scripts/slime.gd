extends Node2D

const SPEED = 50
const BATTLE_SCENE_PATH = "res://scenes/battle.tscn"

var direction = 1
var battle_started := false

@onready var ray_cast_right: RayCast2D = $RayCastRight
@onready var ray_cast_left: RayCast2D = $RayCastLeft
@onready var animated_sprite_2d: AnimatedSprite2D = $AnimatedSprite2D


func _process(delta: float) -> void:
	if battle_started:
		return
	
	if ray_cast_left.is_colliding():
		direction = 1
		animated_sprite_2d.flip_h = false
	
	if ray_cast_right.is_colliding():
		direction = -1
		animated_sprite_2d.flip_h = true
	
	position.x += direction * SPEED * delta
