class_name EntitySpawner
extends Node2D

@export var swim_entity_scene: PackedScene
@export var entity_configs: Array[EntityConfig] = []

@export var base_spawn_interval: float = 1.5
@export var min_spawn_interval: float = 0.4
@export var vertical_margin: float = 120.0

@onready var spawn_timer: Timer = $SpawnTimer

func _ready() -> void:
	Signals.level_changed.connect(_on_level_changed)
	spawn_timer.timeout.connect(_on_spawn_timer_timeout)

func start_spawning() -> void:
	spawn_timer.wait_time = base_spawn_interval
	spawn_timer.start()

func stop_spawning() -> void:
	spawn_timer.stop()

func _on_level_changed(new_level: int) -> void:
	# Spawn-Intervall verkürzt sich pro Level um 10 %, bis zum Minimum
	var new_interval := base_spawn_interval * pow(0.9, new_level - 1)
	spawn_timer.wait_time = max(min_spawn_interval, new_interval)

func _on_spawn_timer_timeout() -> void:
	if not GameState.is_game_active or entity_configs.is_empty() or not swim_entity_scene:
		return
	
	_spawn_random_entity()

func _spawn_random_entity() -> void:
	var config: EntityConfig = entity_configs.pick_random()
	var entity: SwimEntity = swim_entity_scene.instantiate()
	
	# Zufällige Richtung (1 = links nach rechts, -1 = rechts nach links)
	var dir := 1 if randf() > 0.5 else -1
	var viewport_size := get_viewport_rect().size
	
	var spawn_x := -100.0 if dir == 1 else viewport_size.x + 100.0
	var spawn_y := randf_range(vertical_margin, viewport_size.y - vertical_margin)
	
	entity.config = config
	entity.direction = dir
	entity.position = Vector2(spawn_x, spawn_y)
	# Geschwindigkeit steigt leicht mit jedem Level (+8 % pro Level)
	entity.speed_multiplier = 1.0 + (GameState.level - 1) * 0.08
	
	get_parent().add_child(entity)
    