extends Node2D

@export var blessing_pool: Array[Blessing]

@onready var popup: PanelContainer = $Popup
@onready var effect_label: Label = $Effect/EffectLabel

const POWERUP_SFX = preload("uid://ofdcxxf5cftr")

var is_player_nearby: bool = false
var is_used: bool = false


func _unhandled_input(event: InputEvent) -> void:
	# Check if the player presses 'E', is standing nearby, and the chest is still closed
	if event.is_action_pressed("interact") and is_player_nearby and not is_used:
		use_fountain()
		popup.hide()
		

func use_fountain() -> void:
	is_used = true
	var blessing = get_blessing()
	var player = get_tree().get_first_node_in_group("player")
	blessing.boost_stat(player)
	display_effect(blessing)
	
	var sfx_player = AudioStreamPlayer2D.new()
	sfx_player.stream = POWERUP_SFX
	add_child(sfx_player)
	sfx_player.play()
	
	var timer = get_tree().create_timer(2.0)
	await timer.timeout
	queue_free()
	

func display_effect(blessing: Blessing) -> void:
	effect_label.text = blessing.name + " Boosted!"
	effect_label.show()
	

func get_blessing() -> Blessing:
	var total := 0.0
	for blessing in blessing_pool:
		total += blessing.weight

	var roll := randf() * total
	var running := 0.0

	for i in range(blessing_pool.size()):
		running += blessing_pool[i].weight
		if roll < running:
			var picked = blessing_pool[i]
			return picked
	return null
	

func _on_interaction_area_entered(area: Area2D) -> void:
	if area.get_parent().is_in_group("player") and not is_used:
		popup.show()
		is_player_nearby = true
		

func _on_interaction_area_exited(area: Area2D) -> void:
	if area.get_parent().is_in_group("player"):
		popup.hide()
		is_player_nearby = false
