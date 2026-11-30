extends Control

@onready var damage_number: Label = $DamageNumber

var value: int
var is_crit: bool


func _ready() -> void:
	if is_crit:
		damage_number.text = str(value) + '!'
		damage_number.modulate = Color(1, 0, 0)
		damage_number.add_theme_font_size_override("font_size", 16)
	else:
		damage_number.text = str(value)
	
	var tween = create_tween().set_parallel(true)
	#tween.tween_property(self, "global_position:y", global_position.y - 5.0, 0.8).set_trans(Tween.TRANS_QUAD)
	tween.tween_property(self, "modulate:a", 0.0, 0.8)
	
	await tween.finished
	queue_free()
