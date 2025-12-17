extends CharacterBody3D


var SPEED = 8.0
const JUMP_VELOCITY = 12

var sensitivity = 0.002
@onready var player: CharacterBody3D = $"."
@onready var hot_bar: ItemList = $HotBar
var selected = 6
@onready var camera_3d: Camera3D = $Camera3D
@onready var ray_cast_3d: RayCast3D = $Camera3D/RayCast3D
var SPRINT_SPEED = 10.0
var original_speed
var block_type = 6
@onready var anim: AnimationPlayer = $AnimationPlayer
const WORLD = preload("uid://cvnowh4sdmc5l")



func _ready() -> void:
	Input.set_mouse_mode(Input.MOUSE_MODE_CAPTURED)
	original_speed = SPEED

func _unhandled_input(event):
	if event is InputEventMouseMotion:
		rotation.y = rotation.y - event.relative.x * sensitivity
		camera_3d.rotation.x = camera_3d.rotation.x - event.relative.y * sensitivity
		camera_3d.rotation.x = clamp(camera_3d.rotation.x, deg_to_rad(-90), deg_to_rad(90))
		
		
	
func _physics_process(delta: float) -> void:
		
	# Add the gravity.
	if not is_on_floor():
		anim.play("Jump")
		velocity += get_gravity() * delta

	# Handle jump.
	if Input.is_action_just_pressed("Jump") and is_on_floor():
		anim.play("Jump")
		velocity.y = JUMP_VELOCITY

	# Get the input direction and handle the movement/deceleration.
	# As good practice, you should replace UI actions with custom gameplay actions.
	var input_dir := Input.get_vector("A", "D", "W", "S")
	var direction := (transform.basis * Vector3(input_dir.x, 0, input_dir.y)).normalized()
	if direction:
		velocity.x = direction.x * SPEED
		velocity.z = direction.z * SPEED
		if Input.is_action_just_pressed("sprint"):
			SPEED = SPRINT_SPEED
		if Input.is_action_just_released("sprint"):
			SPEED = original_speed
	else:
		velocity.x = move_toward(velocity.x, 0, SPEED)
		velocity.z = move_toward(velocity.z, 0, SPEED)
		anim.play("Idle")
	if Input.is_action_just_pressed("W"):
		anim.play("walk")
	if Input.is_action_just_pressed("A"):
		anim.play("walk")
	if Input.is_action_just_pressed("S"):
		anim.play("walk")
	if Input.is_action_just_pressed("D"):
		anim.play("walk")
	if Input.is_action_just_pressed("quit"):
		
		get_tree().change_scene_to_file("res://Scenes/main_menu.tscn")
		Input.set_mouse_mode(Input.MOUSE_MODE_VISIBLE)

	if Input.is_action_just_pressed("Left_click"):
		if ray_cast_3d.is_colliding():
			if ray_cast_3d.get_collider().has_method("destroy_block"):
				ray_cast_3d.get_collider().destroy_block(ray_cast_3d.get_collision_point() - 
														ray_cast_3d.get_collision_normal())
		anim.play("place_block")
		
	if Input.is_action_just_pressed("Right_click"):
		if ray_cast_3d.is_colliding():
			if ray_cast_3d.get_collider().has_method("place_block"):
				ray_cast_3d.get_collider().place_block(ray_cast_3d.get_collision_point() + 
														ray_cast_3d.get_collision_normal(), selected)
		anim.play("place_block")
		
	if Input.is_action_just_pressed("1"):
		selected = 6
		hot_bar.select(0)
	if Input.is_action_just_pressed("2"):
		selected = 4
		hot_bar.select(1)
	if Input.is_action_just_pressed("3"):
		selected = 0
		hot_bar.select(2)
	if Input.is_action_just_pressed("4"):
		selected = 5
		hot_bar.select(3)
	if Input.is_action_just_pressed("G"):
		pass
	
	move_and_slide()
