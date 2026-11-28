extends SubViewportContainer

@export var target: Node2D

@onready var sub_viewport: SubViewport = $SubViewport
@onready var minimap_camera: Camera2D = $SubViewport/MinimapCamera


func _ready() -> void:
	get_tree().root.set_canvas_cull_mask_bit(1, false)


func set_target(minimap_target) -> void:
	target = minimap_target
	sub_viewport.world_2d = get_tree().root.world_2d


func _process(_delta: float) -> void:
	print(target)
	if not target:
		return
	
	minimap_camera.global_position = target.global_position
