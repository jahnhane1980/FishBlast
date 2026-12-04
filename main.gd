extends Node2D

@onready var spawner: EntitySpawner = $Spawner

func _ready() -> void:
	GameState.start_new_game()
	spawner.start_spawning()
