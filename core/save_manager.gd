extends Node

const SAVE_PATH := "user://savegame.cfg"

func save_highscore(score: int) -> void:
	var config := ConfigFile.new()
	config.set_value("Player", "highscore", score)
	config.save(SAVE_PATH)

func load_highscore() -> int:
	var config := ConfigFile.new()
	if config.load(SAVE_PATH) != OK:
		return 0
	return config.get_value("Player", "highscore", 0)
    