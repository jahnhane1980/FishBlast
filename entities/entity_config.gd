class_name EntityConfig
extends Resource

@export var entity_name: String = "Fisch"
@export var texture: Texture2D
@export var base_speed: float = 250.0
@export var scale_multiplier: float = 1.0
@export var points: int = 10

@export_group("Spezialverhalten")
@export var is_penalty: bool = false          # True = Bombe/Kugelfisch (Minuspunkte)
@export var can_attack: bool = false          # True = Schwimmt auf Spieler zu
@export var attack_time: float = 3.0          # Sekunden bis zum Biss
@export var attack_damage: int = 1
