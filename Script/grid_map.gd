extends GridMap

var particle_scene = preload("uid://dkwc5dmt8m7tm")
var instance

func destroy_block(world_coordinate):
	var map_coordinate = local_to_map(world_coordinate)
	set_cell_item(map_coordinate, -1)
	instance = particle_scene.instantiate()
	instance.position = map_to_local(map_coordinate)
	add_child(instance)
	instance.emitting = true
	
func place_block(world_coordinate, block_index):
	var map_coordinate = local_to_map(world_coordinate)
	set_cell_item(map_coordinate, block_index)
