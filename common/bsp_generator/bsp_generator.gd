extends Node
class_name BSPGenerator

@export var map_size: Vector2i
@export var min_room_size: Vector2i
@export var max_rooms: int

@export var fixed_room_size: Vector2i

var grid_data := {}
var rooms: Array[BSPRoom] #Final rooms

@export_category("Tile Map Settings")
@export var tile_map: TileMapLayer
@export var background_tile_index: int
@export var room_tile_index: int
@export var connection_tile_index: int

const CHEST = preload("uid://cobqg5sqyqmtr")
const CRATE = preload("uid://bl8xdu6qx2h8y")
const FOUNTAIN = preload("uid://c7vc1pdcroysg")


func generate_map(width: int, height: int) -> void:
	map_size = Vector2i(width, height)
	generate()
	shrink_rooms()
	display_rooms()
	set_boundary()
	add_interactables()
	#add_fountains()
	

func generate() -> void:
	var root = BSPRoom.new(Rect2i(Vector2i.ZERO, map_size))
	var queue: Array[BSPRoom] = [root]
	while queue.size() > 0 and (queue.size() + rooms.size()) < max_rooms:
		var current_room = queue.pop_front()
		
		# If current room cannot be split anymore, add it to the final rooms. Otherwise, add its children to the queue
		var new_rooms = current_room.split(min_room_size)
		if new_rooms.is_empty():
			rooms.append(current_room)
		else:
			queue += new_rooms
			
	# Add leftover rooms
	rooms += queue
		

func set_boundary() -> void:
	var map_rect = Rect2i(Vector2i.ZERO, map_size)

	for x in range(map_rect.position.x - 1, map_rect.end.x):
		tile_map.set_cell(Vector2i(x, map_rect.position.y - 1), background_tile_index, Vector2i(0,0))
		tile_map.set_cell(Vector2i(x, map_rect.end.y), background_tile_index, Vector2i(0,0))
		
	for y in range(map_rect.position.y - 1, map_rect.end.y):
		tile_map.set_cell(Vector2i(map_rect.position.x - 1, y), background_tile_index, Vector2i(0,0))
		tile_map.set_cell(Vector2i(map_rect.end.x, y), background_tile_index, Vector2i(0,0))


func shrink_rooms()	-> void:
	if fixed_room_size.x >= min_room_size.x or fixed_room_size.x <= 0:
		fixed_room_size.x = min_room_size.x - 2
	if fixed_room_size.y >= min_room_size.y or fixed_room_size.y <= 0:
		fixed_room_size.y = min_room_size.y - 2
	
	for bsp_room in rooms:
		var rect: Rect2i = bsp_room.room_info
		var center = rect.get_center()
		var new_x = center.x - (fixed_room_size.x / 2)
		var new_y = center.y - (fixed_room_size.y / 2)
		bsp_room.room_info = Rect2i(Vector2i(new_x, new_y), fixed_room_size)
		

func connect_rooms() -> void:
	rooms.sort_custom(func(a, b): return a.room_info.position.x < b.room_info.position.x)
	for i in range(rooms.size() - 1):
		var room_a_center = rooms[i].room_info.get_center()
		var room_b_center = rooms[i+1].room_info.get_center()
		create_hallway(room_a_center, room_b_center)


func create_hallway(start: Vector2i, end: Vector2i) -> void:
	var current = start
	while current.x != end.x:
		if grid_data[current] == "background":
			tile_map.set_cell(current, connection_tile_index, Vector2i(0,0))
			grid_data[current] = "hallway"
		current.x += 1 if end.x > current.x else -1
	while current.y != end.y:
		if grid_data[current] == "background":
			tile_map.set_cell(current, connection_tile_index, Vector2i(0,0))
			grid_data[current] = "hallway"
		current.y += 1 if end.y > current.y else -1


func display_rooms() -> void:
	tile_map.clear()
	
	# Set background
	for y in range(map_size.y):
		for x in range(map_size.x):
			tile_map.set_cell(Vector2i(x,y), background_tile_index, Vector2i(0,0))
			grid_data[Vector2i(x,y)] = "background"
	
	# Display rooms
	for bsp_room: BSPRoom in rooms:
		var rect: Rect2i = bsp_room.room_info
		# Draw the rooms with a 1-tile padding for walls
		for x in range(rect.position.x + 1, rect.end.x - 1):
			for y in range(rect.position.y + 1, rect.end.y - 1):
				tile_map.set_cell(Vector2i(x, y), room_tile_index, Vector2i(0, 0))
				grid_data[Vector2i(x,y)] = "island"


func add_interactables() -> void:
	var empty_islands = rooms.duplicate()
	var island_count = empty_islands.size()
	var chest_count := ceili(float(island_count) / 3.0)
	var crate_count := ceili(float(island_count) / 5.0)
	
	var ptr: int
	for i in range(chest_count):
		ptr = randi_range(0, empty_islands.size() - 1)
		add_chest(empty_islands[ptr])
		empty_islands.remove_at(ptr)
	for i in range(crate_count):
		ptr = randi_range(0, empty_islands.size() - 1)
		add_crate(empty_islands[ptr])
		empty_islands.remove_at(ptr)
	for island in empty_islands:
		add_fountain(island)


func add_chest(island: BSPRoom) -> void:
	var chest = CHEST.instantiate()
	var center = island.room_info.get_center()
	var chest_pos = tile_map.map_to_local(center)
	grid_data[center] = "chest"
	chest.position = chest_pos
	get_parent().add_child(chest)


func add_crate(island: BSPRoom) -> void:
	var crate = CRATE.instantiate()
	var center = island.room_info.get_center()
	var crate_pos = tile_map.map_to_local(center)
	grid_data[center] = "crate"
	crate.position = crate_pos
	get_parent().add_child(crate)
	

func add_fountain(island: BSPRoom) -> void:
	var fountain = FOUNTAIN.instantiate()
	var center = island.room_info.get_center()
	var fountain_pos = tile_map.map_to_local(center)
	grid_data[center] = "fountain"
	fountain.position = fountain_pos
	get_parent().add_child(fountain)
