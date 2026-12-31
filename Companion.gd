extends KinematicBody

# NPC companion that follows the player and helps in combat.

const FOLLOW_DISTANCE = 3.0
const MOVE_SPEED = 4.0
const ATTACK_RANGE = 5.0
const ATTACK_COOLDOWN = 1.5

var velocity = Vector3.ZERO
var gravity = Vector3(0, -1, 0) * 26.0
var attack_timer = 0.0
var state = "follow"  # follow, attack, idle

func _physics_process(delta):
	if Globals.Player == null or not is_instance_valid(Globals.Player):
		return

	attack_timer -= delta
	var player_pos = Globals.Player.global_transform.origin
	var dist = global_transform.origin.distance_to(player_pos)

	if dist > FOLLOW_DISTANCE:
		state = "follow"
		var dir = (player_pos - global_transform.origin).normalized()
		dir.y = 0
		velocity.x = dir.x * MOVE_SPEED
		velocity.z = dir.z * MOVE_SPEED
		if dir.length() > 0.1:
			look_at(player_pos, Vector3.UP)
	else:
		state = "idle"
		velocity.x = 0
		velocity.z = 0

	if attack_timer <= 0.0:
		for e in get_tree().get_nodes_in_group("enemies"):
			if is_instance_valid(e) and e.has_method("take_damage"):
				var e_dist = global_transform.origin.distance_to(e.global_transform.origin)
				if e_dist < ATTACK_RANGE:
					e.take_damage(5.0, e.global_transform.origin, false)
					attack_timer = ATTACK_COOLDOWN
					break

	velocity += gravity * delta
	velocity = move_and_slide(velocity, Vector3.UP)
