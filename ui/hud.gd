class_name HUD
extends CanvasLayer

@onready var score_label: Label = $MarginContainer/TopBar/ScoreLabel
@onready var level_label: Label = $MarginContainer/TopBar/LevelLabel
@onready var lives_label: Label = $MarginContainer/TopBar/LivesLabel

@onready var game_over_panel: PanelContainer = $GameOverPanel
@onready var final_score_label: Label = $GameOverPanel/VBoxContainer/FinalScoreLabel
@onready var highscore_label: Label = $GameOverPanel/VBoxContainer/HighscoreLabel
@onready var restart_button: Button = $GameOverPanel/VBoxContainer/RestartButton

func _ready() -> void:
	Signals.score_changed.connect(_on_score_changed)
	Signals.lives_changed.connect(_on_lives_changed)
	Signals.level_changed.connect(_on_level_changed)
	Signals.game_over.connect(_on_game_over)
	
	restart_button.pressed.connect(_on_restart_pressed)
	game_over_panel.hide()

func _on_score_changed(new_score: int) -> void:
	score_label.text = "Punkte: %d" % new_score

func _on_level_changed(new_level: int) -> void:
	level_label.text = "Level: %d" % new_level

func _on_lives_changed(new_lives: int) -> void:
	lives_label.text = "Leben: %d" % new_lives

func _on_game_over() -> void:
	final_score_label.text = "Erreichte Punkte: %d" % GameState.score
	highscore_label.text = "Highscore: %d" % GameState.highscore
	game_over_panel.show()

func _on_restart_pressed() -> void:
	game_over_panel.hide()
	# Alle noch im Aquarium befindlichen Fische entfernen
	for node in get_tree().get_nodes_in_group("entities"):
		node.queue_free()
	
	GameState.start_new_game()
