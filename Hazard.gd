extends Area

# Environmental hazard. Types: spike, lava, crumbling_floor.

export var hazard_type = "spike"  # spike, lava, crumbling_floor
export var damage = 5.0
export var crumble_delay = 1.0

var crumble_timer = 0.0
var crumbling = false

func _ready():
	connect("body_entered", self, "_on_body_entered")

func _on_body_entered(body):
	if body != Globals.Player:
		return
	match hazard_type:
		"spike":
			if Globals.Player.has_method("take_hit"):
				Globals.Player.take_hit(damage, global_transform.origin)
		"lava":
			if Globals.Player.has_method("take_hit"):
				Globals.Player.take_hit(damage, global_transform.origin)
		"crumbling_floor":
			if not crumbling:
				crumbling = true
				crumble_timer = crumble_delay

func _process(delta):
	if crumbling:
		crumble_timer -= delta
		if crumble_timer <= 0.0:
			queue_free()
