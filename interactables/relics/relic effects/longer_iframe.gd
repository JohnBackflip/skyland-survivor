extends RelicEffect
class_name LongerIframe

@export var extra_duration: float = 1.0

func on_equip(player: CharacterBody2D) -> void:
	player.stats.invincibility_duration += extra_duration

func on_remove(player: CharacterBody2D) -> void:
	player.stats.invincibility_duration -= extra_duration
