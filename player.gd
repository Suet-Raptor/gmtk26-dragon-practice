extends CharacterBody2D

@onready var rigid_body : RigidBody2D = $RigidBody2D3
@onready var visual_pullback_indicator : Sprite2D = $aroo
@onready var legs_area: Area2D = $LegsArea


@export var grounded_launch_multiplier : float = 5
@export var flap_multiplier : float = 0.5

var mouse_start_position : Vector2 
var pull_back_vector : Vector2



func _physics_process(delta: float) -> void:
	position = rigid_body.global_position
	rigid_body.position = Vector2()
	
	if legs_on_ground():
		print("le floor")
	
	if Input.is_action_just_pressed("grab to pull back"):
		mouse_start_position = get_global_mouse_position()
	
	if Input.is_action_pressed("grab to pull back"):
		visual_pullback_indicator.visible = true
		pull_back_vector = mouse_start_position - get_global_mouse_position()
		visual_pullback_indicator.scale = Vector2(0.01,0.01) * pull_back_vector.length()
		visual_pullback_indicator.rotation = pull_back_vector.angle() + deg_to_rad(45)
	
	
	if Input.is_action_just_released("grab to pull back"):
		visual_pullback_indicator.visible = false
		if legs_on_ground():
			rigid_body.linear_velocity = pull_back_vector * grounded_launch_multiplier
		else :
			rigid_body.linear_velocity = pull_back_vector * flap_multiplier
			
	

func legs_on_ground() -> bool:
	
	if legs_area.get_overlapping_bodies().is_empty():
		return false
	else:
		return true
	
