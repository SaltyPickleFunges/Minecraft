extends Node3D

@onready var grid_map: GridMap = $GridMap
@onready var player: CharacterBody3D = $Player
@onready var player_cam: CharacterBody3D = $Player
@onready var tp_node: Node3D = $Tp_node



func _on_tp_area_body_shape_entered(_body_rid: RID, body: Node3D, _body_shape_index: int, _local_shape_index: int) -> void:
	body.global_position = tp_node.global_position
