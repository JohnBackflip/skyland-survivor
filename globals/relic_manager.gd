extends Node

var player_ref: CharacterBody2D

var active_relics: Array[Relic]

func add_relic(relic: Relic) -> void:
	print("Relic equipped on ", player_ref)
	active_relics.append(relic)
	relic.equip(player_ref)
	

func remove_relic(relic: Relic) -> void:
	active_relics.erase(relic)
	relic.unequip(player_ref)


func trigger_on_hit(player: CharacterBody2D, target: CharacterBody2D, damage: float) -> void:
	for relic in active_relics:
		for effect in relic.effects:
			if effect and effect.has_method("on_hit"):
				effect.on_hit(player, target, damage)


func trigger_on_kill(player: CharacterBody2D, enemy: CharacterBody2D) -> void:
	for relic in active_relics:
		for effect in relic.effects:
			if effect and effect.has_method("on_kill"):
				effect.on_kill(player, enemy)
