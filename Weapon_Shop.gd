extends Control

# Simple weapon upgrade shop. Spends zenny to upgrade stats.

var upgrades = [
	{"name": "BUSTER DAMAGE", "level_var": "buster_damage_level", "costs": Globals.UPGRADE_COSTS},
	{"name": "SWORD SPEED", "level_var": "sword_speed_level", "costs": Globals.UPGRADE_COSTS},
	{"name": "LASER COOLDOWN", "level_var": "laser_cooldown_level", "costs": Globals.UPGRADE_COSTS},
	{"name": "HP MAX", "level_var": "hp_max_level", "costs": Globals.HP_UPGRADE_COSTS}
]

var selected = 0

func _ready():
	_make_ui()

func _make_ui():
	var vbox = VBoxContainer.new()
	vbox.rect_position = Vector2(50, 50)
	vbox.rect_size = Vector2(500, 400)
	add_child(vbox)

	var title = Label.new()
	title.text = "WEAPON SHOP  (Zenny: " + str(Globals.zenny) + ")"
	title.rect_min_size = Vector2(500, 40)
	vbox.add_child(title)

	for i in range(upgrades.size()):
		var upg = upgrades[i]
		var lvl = int(Globals.get(upg["level_var"]))
		var btn = Button.new()
		var cost = "MAX"
		if lvl < Globals.UPGRADE_MAX:
			cost = str(upg["costs"][lvl]) + " Z"
		btn.text = upg["name"] + "  Lv." + str(lvl) + "  " + cost
		btn.rect_min_size = Vector2(480, 40)
		btn.connect("pressed", self, "_on_upgrade_pressed", [i])
		vbox.add_child(btn)

	var back_btn = Button.new()
	back_btn.text = "BACK"
	back_btn.rect_min_size = Vector2(480, 40)
	back_btn.connect("pressed", self, "_on_back_pressed")
	vbox.add_child(back_btn)

func _on_upgrade_pressed(idx):
	var upg = upgrades[idx]
	var lvl = int(Globals.get(upg["level_var"]))
	if lvl >= Globals.UPGRADE_MAX:
		return
	var cost = upg["costs"][lvl]
	if Globals.zenny < cost:
		return
	Globals.zenny -= cost
	Globals.set(upg["level_var"], lvl + 1)
	for c in get_children():
		c.queue_free()
	_make_ui()

func _on_back_pressed():
	get_tree().change_scene("res://OverworldMap.tscn")
