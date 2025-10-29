extends Area2D

signal in_contact

@export var SPEED = 400 #How fast the ball is moving in Pixel/s
var velocity : Vector2
var screen_size : Vector2
var starting_position : Vector2

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	screen_size = get_viewport_rect().size
	starting_position = Vector2(screen_size.x/2, screen_size.y/2)
	position = Vector2(starting_position)
	
	var direction: Vector2 = Vector2(randf_range(-1, 1),randf_range(-1, 1))
	velocity = Vector2(direction) * SPEED
	pass # Replace with function body.

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	
	position.x = position.x + (velocity.x * delta)
	position.y = position.y + (velocity.y * delta)
	position = position.clamp(Vector2.ZERO, screen_size)
	
	if ((position.x > screen_size.x-10) || position.x < 10):
		velocity.x *= -1
	if ((position.y > screen_size.y-10) || position.y < 10):
		velocity.y *= -1


func _on_area_entered(area: Area2D) -> void:
	in_contact.emit()
	
	#Name of the collided Instance
	print("collided with:", area.name)
	
	# Get the name of the Colliding object
	var parent_node = area.get_parent()
	
	
	if (area.name):
		print("Parent Node exists")
		print("Parent Name: ", )
		if area.name == "Player":
			print("This is Player Signal")
			velocity.x *= -1
			print("collided with Player")
		
		if area.name == "wall":
			velocity.y *= -1
			print("collided with Wall")
	else: 
		print("Parent does not exist")
		print("No parent Node")
	
