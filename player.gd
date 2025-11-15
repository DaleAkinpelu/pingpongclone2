extends Area2D

class_name Player

@export var SPEED = 400.0 # How fast the player is moving
var screen_size
var velocity
var shape_size

var new_vector : Vector2

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	start()


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	velocity = Vector2.ZERO
	if Input.is_action_pressed("d_Down"):
		velocity.y += 1
	if Input.is_action_pressed("d_Up"):
		velocity.y -= 1
		
	if velocity.length() > 0:
		velocity = velocity.normalized() * SPEED
		
	
	position.y = position.y + (velocity.y * delta)
	position = position.clamp(new_vector, screen_size)
	
	
func start():
	screen_size = get_viewport_rect().size
	shape_size = $CollisionShape2D.shape.size
	position.x = screen_size.y/16
	position.y = screen_size.y/2
	
	shape_size.y/2
	screen_size.y -= shape_size.y/2
	new_vector = Vector2(0, shape_size.y/2 )
	


func _on_area_shape_entered(area_rid: RID, area: Area2D, area_shape_index: int, local_shape_index: int) -> void:
	
	pass # Replace with function body.
