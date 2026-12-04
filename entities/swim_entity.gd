class_name SwimEntity
extends Area2D

@export var config: EntityConfig

var direction: int = 1          # 1 = links nach rechts, -1 = rechts nach links
var speed_multiplier: float = 1.0
var is_attacking: bool = false
var attack_timer: float = 0.0
var initial_scale: Vector2

@onready var sprite: Sprite2D = $Sprite2D
@onready var collision_shape: CollisionShape2D = $CollisionShape2D

func _ready() -> void:
	add_to_group("entities")
	input_pickable = true
	input_event.connect(_on_input_event)
	
	if config:
		_apply_config()

func _apply_config() -> void:
	if config.texture:
		sprite.texture = config.texture
		# Kollisionsbox automatisch an Texturgröße anpassen
		var rect_shape := RectangleShape2D.new()
		rect_shape.size = config.texture.get_size()
		collision_shape.shape = rect_shape
	
	scale = Vector2.ONE * config.scale_multiplier
	initial_scale = scale
	sprite.flip_h = (direction < 0)

func _process(delta: float) -> void:
	if not config or not GameState.is_game_active:
		return
	
	if is_attacking:
		_process_attack(delta)
	else:
		_process_swimming(delta)

func _process_swimming(delta: float) -> void:
	position.x += config.base_speed * speed_multiplier * direction * delta
	# Leichtes Wippen beim Schwimmen
	position.y += sin(Time.get_ticks_msec() * 0.005) * 30.0 * delta
	
	# Prüfen, ob Angreifer-Fisch in der Bildschirmmitte startet anzugreifen
	var screen_center_x := get_viewport_rect().size.x * 0.5
	if config.can_attack and abs(position.x - screen_center_x) < 100.0:
		is_attacking = true
		return
	
	# Aufräumen, wenn Bildschirm verlassen
	var margin := 200.0
	var screen_width := get_viewport_rect().size.x
	if (direction == 1 and position.x > screen_width + margin) or (direction == -1 and position.x < -margin):
		queue_free()

func _process_attack(delta: float) -> void:
	attack_timer += delta
	var progress := attack_timer / config.attack_time
	# Visuelles Heranzoomen auf den Spieler
	scale = initial_scale * (1.0 + progress * 1.5)
	
	if attack_timer >= config.attack_time:
		Signals.player_damaged.emit(config.attack_damage)
		queue_free()

func _on_input_event(_viewport: Node, event: InputEvent, _shape_idx: int) -> void:
	if not GameState.is_game_active:
		return
		
	# Reagiert sowohl auf Smartphone-Touch als auch auf Mausklick beim Testen am PC
	var is_tap := (event is InputEventScreenTouch and event.pressed) or \
				  (event is InputEventMouseButton and event.pressed and event.button_index == MOUSE_BUTTON_LEFT)
	
	if is_tap:
		Signals.entity_tapped.emit(config.points, config.is_penalty)
		queue_free()
