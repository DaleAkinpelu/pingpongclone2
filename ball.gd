extends Area2D

class_name Ball
signal in_contact

@export var SPEED = 400 #How fast the ball is moving in Pixel/s

var velocity : Vector2
var screen_size : Vector2
var starting_position : Vector2


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	start()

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
		if area is Player:
			print("This is Player Signal")
			velocity.x *= -1
		
		if area is Wall:
			velocity.y *= -1
			print("collided with Wall")
			
		if area is Goal:
			print("Collided with Goal")
	else: 
		print("No parent Node")
	
func start():
	screen_size = get_viewport_rect().size
	starting_position = Vector2(screen_size.x/2, screen_size.y/2)
	position = Vector2(starting_position)
	
	var direction: Vector2 = Vector2(randf_range(-1, 1),randf_range(-1, 1))
	velocity = Vector2(direction) * SPEED
