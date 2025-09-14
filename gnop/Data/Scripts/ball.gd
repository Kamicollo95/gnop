extends RigidBody2D

var oldVel = Vector2.ZERO
var maxSpeed = 3000*GlobalVar.difficulty

func _input(_event: InputEvent) -> void:
	if Input.is_action_just_pressed("Pause"):
		var currVel = linear_velocity
		linear_velocity = oldVel
		oldVel = currVel

func _integrate_forces(state: PhysicsDirectBodyState2D) -> void:
	if state.linear_velocity.length() > maxSpeed:
		state.linear_velocity=state.linear_velocity.normalized()*maxSpeed


func _on_body_entered(_body: Node) -> void:
	$Bounce.play()
