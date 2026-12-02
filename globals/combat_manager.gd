extends Node

var player

var damage_dealt_modifier: float = 1.0
var damage_received_modifier: float = 1.0


func get_active_player() -> void:
	if is_instance_valid(player) and player.is_inside_tree():
		return
	var object = get_tree().get_first_node_in_group("player")
	player = object


func calculate_damage(is_crit: bool, sidearm_damage: float = 0.0) -> float:
	get_active_player()
	var player_stats = player.stats
	var damage = player_stats.damage + sidearm_damage
	var crit_damage = player_stats.crit_damage
	if is_crit:
		return (damage * (1.0 + crit_damage)) * damage_dealt_modifier
	else:
		return damage * damage_dealt_modifier


func roll_crit() -> bool:
	get_active_player()
	var player_stats = player.stats
	var crit_rate = player_stats.crit_rate
	if crit_rate <= 0.0:
		return false
	if crit_rate >= 100.0:
		return true
	return randf() * 100.0 < crit_rate
