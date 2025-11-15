extends Area2D

class_name Goal
signal hit


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func _on_area_entered(area: Area2D) -> void:
	hide() #Hide the Ball after coming in contact with Goal
	hit.emit() # Emits a signal called 'hit'
	
	
	pass # Replace with function body.
