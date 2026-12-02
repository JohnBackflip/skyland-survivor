extends RelicEffect
class_name Berserk


func on_equip(_player: CharacterBody2D) -> void:
	CombatManager.damage_dealt_modifier += 0.25
	CombatManager.damage_received_modifier  += 0.25
	

func on_remove(_player: CharacterBody2D) -> void:
	CombatManager.damage_dealt_modifier -= 0.25
	CombatManager.damage_received_modifier -= 0.25
