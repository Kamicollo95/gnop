extends Path2D

@export var movement = 0.0
@export var letMove = false
@export var aiTimeAdj = 0.0
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.



# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	var velocity = 0.0
	aiTimeAdj = clampf(aiTimeAdj+0.0005*delta*GlobalVar.difficulty,0.0,0.5)
	if letMove:
		velocity = lerpf(velocity,velocity+movement,0.5+aiTimeAdj)*GlobalVar.difficulty
		$PaddleLocation.progress_ratio += velocity*delta
