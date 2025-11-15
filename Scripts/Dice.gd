extends Area2D

class_name Dice

signal game_over

const SPEED: float = 80.0;
const ROTATION_SPEED: float = 5.0
var rotation_direction: int = [-1, 1].pick_random()
@onready var sprite_2d: Sprite2D = $Sprite2D

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


func _physics_process(delta: float) -> void:
	sprite_2d.rotate(rotation_direction *  ROTATION_SPEED * delta)
	move_local_y(SPEED * delta)
	check_game_over()


func check_game_over() -> void:
	if get_viewport_rect().end.y < position.y:
		game_over.emit()
		queue_free()
