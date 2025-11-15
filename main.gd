extends Node

@export var mob_scene: PackedScene
@export var wall_scene: PackedScene

var score : Vector2

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	score = Vector2.ZERO


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func _on_score_counter() -> void:
	score = Vector2(score.x, score.y+1)
	pass # Replace with function body.


func _on_score_counter_2() -> void:
	score = Vector2(score.x+1, score.y)
	pass # Replace with function body.
