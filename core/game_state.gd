extends Node

@export var starting_lives: int = 3
@export var points_per_level: int = 100

var score: int = 0
var highscore: int = 0
var lives: int = 3
var level: int = 1
var is_game_active: bool = false

func _ready() -> void:
	highscore = SaveManager.load_highscore()
	Signals.entity_tapped.connect(_on_entity_tapped)
	Signals.player_damaged.connect(_on_player_damaged)

func start_new_game() -> void:
	score = 0
	lives = starting_lives
	level = 1
	is_game_active = true
	
	Signals.score_changed.emit(score)
	Signals.lives_changed.emit(lives)
	Signals.level_changed.emit(level)

func _on_entity_tapped(points: int, is_penalty: bool) -> void:
	if not is_game_active:
		return
	
	if is_penalty:
		score = max(0, score - abs(points))
	else:
		score += points
		_check_level_up()
	
	Signals.score_changed.emit(score)

func _check_level_up() -> void:
	var calculated_level := 1 + int(score / points_per_level)
	if calculated_level > level:
		level = calculated_level
		Signals.level_changed.emit(level)

func _on_player_damaged(damage: int) -> void:
	if not is_game_active:
		return
		
	lives = max(0, lives - damage)
	Signals.lives_changed.emit(lives)
	
	if lives <= 0:
		_trigger_game_over()

func _trigger_game_over() -> void:
	is_game_active = false
	if score > highscore:
		highscore = score
		SaveManager.save_highscore(highscore)
	Signals.game_over.emit()
