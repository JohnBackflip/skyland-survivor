extends RelicEffect
class_name Intangibility


func on_equip(player: CharacterBody2D) -> void:
	player.set_collision_mask_value(3, false)
	print("Intangibility applied!")

func on_remove(player: CharacterBody2D) -> void:
	player.set_collision_mask_value(3, true)
