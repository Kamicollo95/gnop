extends Node2D

var rightScoreCount = 0
var leftScoreCount = 0


func SpawnBall():
	$Ball.linear_velocity = Vector2.ZERO
	$Ball.global_transform.origin = $BallSpawn.position
	$PlayerOne.canMove = true
	$PlayerTwo.canMove = true
	$BallRespawnTimer.start()
	await $BallRespawnTimer.timeout
	$Ball.linear_velocity = Vector2(randf_range(300, 400)*(randi_range(0,1)*2-1), randf_range(40, 50)*(randi_range(0,1)*2-1))



func _input(_event: InputEvent) -> void:
	if Input.is_action_just_pressed("Pause"):
		$AI.letMove = !$AI.letMove
		$PlayerOne.canMove = !$PlayerOne.canMove




# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	SpawnBall()

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	if Input.is_action_pressed("Exit"):
		queue_free()
	
func _on_left_hit(_body: Node2D) -> void:
	$Score.play()
	$PlayerTwo.canMove = false
	$PlayerOne.canMove = false
	$Ball.linear_velocity = Vector2.ZERO
	$Ball.sleeping = true
	$Ball.global_position.x = 8
	$ScoreMessage.text = 'Right Side Scores!'
	$ScoreMessage.show()
	$ScoreTimer.start()
	rightScoreCount += 1
	$RightScoreLabel.text = str(rightScoreCount)
	await $ScoreTimer.timeout
	$ScoreMessage.hide()
	if rightScoreCount >= 10:
		$Win.play()
		$GameOverTimer.start()
		$ScoreMessage.text = 'Right Side Wins!'
		$ScoreMessage.show()
		await $GameOverTimer.timeout
		$ScoreMessage.hide()
		queue_free()
	else:
		SpawnBall()
	
	


func _on_right_hit(_body: Node2D) -> void:
	$Score.play()
	$PlayerTwo.canMove = false
	$PlayerOne.canMove = false
	$Ball.linear_velocity = Vector2.ZERO
	$Ball.sleeping = true
	$Ball.global_position.x = 846
	$ScoreMessage.text = 'Left Side Scores!'
	$ScoreMessage.show()
	$ScoreTimer.start()
	leftScoreCount += 1
	$LeftScoreLabel.text = str(leftScoreCount)
	await $ScoreTimer.timeout
	$ScoreMessage.hide()
	if leftScoreCount >= 10:
		$Win.play()
		$GameOverTimer.start()
		$ScoreMessage.text = 'Left Side Wins!'
		$ScoreMessage.show()
		await $GameOverTimer.timeout
		$ScoreMessage.hide()
		queue_free()
	else:
		SpawnBall()
