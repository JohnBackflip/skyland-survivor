extends Resource
class_name Blessing

enum Stat {HEALTH, ATTACK_SPEED, DAMAGE}

@export var stat: Stat


func boost_stat(player) -> void:
	if player:
		var player_stats = player.stats
		if stat == Stat.HEALTH:
			var hp_percentage = player_stats.current_health / player_stats.max_health
			player_stats.max_health += 100.0
			player_stats.current_health = player_stats.max_health * hp_percentage
			player.health_changed.emit()
		elif stat == Stat.DAMAGE:
			player_stats.damage += 5.0
		elif stat == Stat.ATTACK_SPEED:
			player_stats.attack_speed += 0.3
