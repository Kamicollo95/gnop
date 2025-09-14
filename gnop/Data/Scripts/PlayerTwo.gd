extends Path2D

@export var canMove = false
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	var velocity = 0
	if canMove:
		if Input.is_action_pressed("playerTwoUp"):
			velocity = lerpf(velocity,velocity+-1.5,0.5)
		if Input.is_action_pressed("playerTwoDown"):
			velocity = lerpf(velocity,velocity+1.5,0.5)
	
	$PaddleLocation.progress_ratio += velocity*delta
	
