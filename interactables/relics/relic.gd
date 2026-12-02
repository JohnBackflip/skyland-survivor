extends Resource
class_name Relic

@export var name: String
@export var art: Texture2D
@export var description: String
@export var effects: Array[RelicEffect]


func equip(player: Node) -> void:
	print("relic equipped")
	for effect in effects:
		if effect:
			print(effect)
			effect.on_equip(player)


func unequip(player: Node) -> void:
	for effect in effects:
		if effect:
			effect.on_remove(player)
