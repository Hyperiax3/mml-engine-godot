# Difficulty modes
var difficulty = 1  # 0 = Easy, 1 = Normal, 2 = Hard
const DIFFICULTY_NAMES = ["EASY", "NORMAL", "HARD"]
const DIFFICULTY_ENEMY_HP = [0.7, 1.0, 1.4]
const DIFFICULTY_ENEMY_DAMAGE = [0.6, 1.0, 1.3]
const DIFFICULTY_SPAWN_RATE = [1.3, 1.0, 0.8]

# Achievement tracking
var achievements = {}
const ACHIEVEMENT_LIST = [
	"first_combo", "combo_3x", "first_boss", "all_levels", "no_damage_clear",
	"collect_1000_zenny", "defeat_100_enemies", "find_secret", "upgrade_all",
	"reach_ice_field"
]
