extends CharacterBody3D

@onready var shoot_point = $ShootPoint
@export var bullet_scene : PackedScene

@onready var time_bet_shots = $TimeBetweenShots

@export var bullets_in_volley = 20
@export var time_between_bullets = 0.05
@export var time_between_volleys = 0.5
var shots_fired_in_volley = 0

var player

var target_position: Vector3
var has_target: bool = false

var is_in_pos = false
var can_shoot = false

func _ready() -> void:
	player = get_tree().get_first_node_in_group("player")
	time_bet_shots.wait_time = time_between_bullets
	#time_bet_shots.start()


func _physics_process(delta: float) -> void:
	if player != null:
		look_at(player.global_position)
	
	if has_target:
		var dir_to_target = global_position.direction_to(target_position)
		velocity = dir_to_target * 10
	else:
		velocity = Vector3.ZERO
	
	if global_position.distance_to(target_position) <= 0.5:
		is_in_pos = true
		can_shoot = true
	
	move_and_slide()

func shoot_bullet():
	if can_shoot == true:
		time_bet_shots.start()
		var bullet = bullet_scene.instantiate()
		get_tree().current_scene.add_child(bullet)
		bullet.global_position = shoot_point.global_position
		bullet.launch(-shoot_point.global_transform.basis.z)


func _on_time_between_shots_timeout() -> void:
	if is_in_pos == true:
		shoot_bullet()
		shots_fired_in_volley += 1
	
		if shots_fired_in_volley >= bullets_in_volley:
			shots_fired_in_volley = 0
			time_bet_shots.wait_time = time_between_volleys
		else:
			time_bet_shots.wait_time = time_between_bullets
	
		#time_bet_shots.start()


func move_to(target: Vector3, delta):
	target_position = target
	has_target = true


func _on_drone_tree_exited() -> void:
	pass # Replace with function body.


func _on_visible_on_screen_notifier_3d_screen_exited() -> void:
	queue_free()
