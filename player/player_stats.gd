extends Resource
class_name PlayerStats

@export var max_health: float = 200.0
@export var health_regen: float = 5.0
@export var damage: float = 10.0
@export var attack_speed: float = 1.0
@export var speed: float = 150.0
@export var crit_rate: int = 50
@export var crit_damage: float = 0.5

var current_health: float = max_health
var invincibility_duration: float = 1.0
var damage_dealt_modifier: float = 1.0
var damage_received_modifier: float = 1.0


func get_final_damage_dealt(crit: bool) -> float:
	if crit:
		return (damage * (1.0 + crit_damage)) * damage_dealt_modifier
	else:
		return damage * damage_dealt_modifier


func roll_crit() -> bool:
	if (randi_range(0, 100) <= crit_rate):
		return true
	else:
		return false


func take_damage(value) -> void:
	current_health -= value
	current_health = clampf(current_health, 0.0, max_health)


func regenerate_health() -> void:
	if current_health < max_health:
		current_health += max_health * (health_regen / 100.0)
		current_health = clampf(current_health, 0.0, max_health)
