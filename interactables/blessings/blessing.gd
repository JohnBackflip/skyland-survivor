extends Resource
class_name Blessing

enum Stat {HEALTH, ATTACK_SPEED, DAMAGE, CRIT_RATE, CRIT_DAMAGE, SPEED}

@export var stat: Stat
@export var name: String
@export var weight: int


func boost_stat(player) -> void:
	if player:
		var player_stats = player.stats
		match stat:
			Stat.HEALTH:
				var hp_percentage = player_stats.current_health / player_stats.max_health
				player_stats.max_health += 100.0
				player_stats.current_health = player_stats.max_health * hp_percentage
				player.health_changed.emit()
			Stat.DAMAGE:
				player_stats.damage += 5.0
			Stat.ATTACK_SPEED:
				player_stats.attack_speed += 0.3
			Stat.CRIT_RATE:
				player_stats.crit_rate += 10
			Stat.CRIT_DAMAGE:
				player_stats.crit_damage += 0.5
			Stat.SPEED:
				player_stats.speed += 10.0
