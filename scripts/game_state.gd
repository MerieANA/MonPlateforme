extends Node

# --- Score & vies ---
var score: int = 0
var lives: int = 3
var current_level: int = 1

# --- Stats du niveau en cours ---
var level_timer: float = 0.0
var is_timing: bool = false
var level_apples: int = 0
var total_apples: int = 0

# --- Combo ---
var combo: int = 0
var combo_timer: float = 0.0
const COMBO_WINDOW := 2.5

# --- Seuils de temps pour 3 etoiles ---
const TIME_THRESHOLDS := {1: 45.0, 2: 60.0, 3: 90.0, 4: 75.0, 5: 120.0}

# --- Donnees sauvegardees ---
var best_times := {1: -1.0, 2: -1.0, 3: -1.0, 4: -1.0, 5: -1.0}
var high_score: int = 0
var stars := {1: 0, 2: 0, 3: 0, 4: 0, 5: 0}

const SAVE_PATH := "user://save.json"

const LEVEL_NAMES := {1: "Les Prairies", 2: "Les Rochers", 3: "Les Hauteurs", 4: "La Jungle", 5: "Le Sommet"}

# --- Checkpoint ---
var checkpoint_pos: Vector2 = Vector2.ZERO
var has_checkpoint: bool = false

# --- Options audio ---
var music_volume: float = 0.8
var sfx_volume: float = 0.9

# --- Boss ---
var boss_defeated: bool = false

func _ready():
	_load_save()

func _process(delta: float):
	if is_timing:
		level_timer += delta
	if combo_timer > 0.0:
		combo_timer -= delta
		if combo_timer <= 0.0:
			combo = 0

# --- Actions de jeu ---

func reset():
	score = 0
	lives = 3
	current_level = 1
	boss_defeated = false
	start_level()

func reset_for_level():
	score = 0
	lives = 3
	boss_defeated = false
	start_level()

func start_level():
	level_timer = 0.0
	level_apples = 0
	combo = 0
	combo_timer = 0.0
	is_timing = true
	clear_checkpoint()

func clear_checkpoint():
	checkpoint_pos = Vector2.ZERO
	has_checkpoint = false

func increment_combo():
	combo += 1
	combo_timer = COMBO_WINDOW
	var bonus: int = combo * 5
	score += bonus

func collect_apple():
	level_apples += 1
	score += 10

func level_complete():
	is_timing = false
	# Calcul des etoiles
	var s := 1
	if total_apples > 0 and level_apples >= total_apples:
		s += 1
	if level_timer <= TIME_THRESHOLDS[current_level]:
		s += 1
	stars[current_level] = max(stars.get(current_level, 0), s)
	# Meilleur temps
	if best_times[current_level] < 0.0 or level_timer < best_times[current_level]:
		best_times[current_level] = level_timer
	if score > high_score:
		high_score = score
	_save()
	Transition.fade_to("res://scenes/level_result.tscn")

func next_level():
	current_level += 1
	if current_level > 5:
		Transition.fade_to("res://scenes/win.tscn")
	else:
		start_level()
		Transition.fade_to("res://scenes/level.tscn")

func game_over():
	is_timing = false
	_save()
	Transition.fade_to("res://scenes/game_over.tscn")

# --- Sauvegarde ---

func _save():
	var data := {
		"best_times": {"1": best_times[1], "2": best_times[2], "3": best_times[3], "4": best_times[4], "5": best_times[5]},
		"high_score": high_score,
		"stars": {"1": stars[1], "2": stars[2], "3": stars[3], "4": stars[4], "5": stars[5]},
		"music_volume": music_volume,
		"sfx_volume": sfx_volume,
	}
	var f := FileAccess.open(SAVE_PATH, FileAccess.WRITE)
	if f:
		f.store_string(JSON.stringify(data))
		f.close()

func _load_save():
	if not FileAccess.file_exists(SAVE_PATH):
		return
	var f := FileAccess.open(SAVE_PATH, FileAccess.READ)
	if not f:
		return
	var data: Variant = JSON.parse_string(f.get_as_text())
	f.close()
	if not data is Dictionary:
		return
	if "best_times" in data:
		for k in ["1", "2", "3", "4", "5"]:
			best_times[int(k)] = float(data["best_times"].get(k, -1.0))
	if "high_score" in data:
		high_score = int(data["high_score"])
	if "stars" in data:
		for k in ["1", "2", "3", "4", "5"]:
			stars[int(k)] = int(data["stars"].get(k, 0))
	if "music_volume" in data:
		music_volume = float(data["music_volume"])
	if "sfx_volume" in data:
		sfx_volume = float(data["sfx_volume"])
