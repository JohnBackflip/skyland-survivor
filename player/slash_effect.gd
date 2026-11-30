extends AnimatedSprite2D

@onready var collision_shape: CollisionShape2D = $Hitbox/CollisionShape2D

signal finished_attack(targets)
signal target_hit(target)

var damage: float

# Keep a list of enemies this specific slash has already damaged
var targets_hit: Array[Node] = []

func _ready() -> void:
	play()
	await animation_finished
	finished_attack.emit(targets_hit)
	queue_free()

func _on_hitbox_area_entered(area: Area2D) -> void:
	var enemy = area.get_parent()
	
	if enemy.is_in_group("enemy") and area.is_in_group("hurtbox"):
		if enemy in targets_hit:
			return
			
		# Register the hit
		targets_hit.append(enemy)
		target_hit.emit(enemy)
		#enemy.take_damage(damage)
