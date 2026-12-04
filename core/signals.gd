extends Node

signal entity_tapped(points: int, is_penalty: bool)
signal player_damaged(damage: int)
signal score_changed(new_score: int)
signal lives_changed(new_lives: int)
signal level_changed(new_level: int)
signal game_over
