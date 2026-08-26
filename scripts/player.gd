extends CharacterBody3D

@export var bullet_scene: PackedScene
@export var max_tilt_angle = deg_to_rad(45.0)

@onready var shoot_point: Node3D = $ShootPoint
@onready var body_mesh: Node3D = $player_mesh

@onready var bullet_timer: Timer = $BulletTimer
@export var time_bet_bullets: float = 0.08

@export var def_move_speed = 50.0
var move_speed

var input_dir

func _ready() -> void:
	move_speed = def_move_speed
	bullet_timer.wait_time = time_bet_bullets

func _physics_process(delta: float) -> void:
	get_move_inputs()
	global_position.x = clamp(global_position.x, -55, 55)
	global_position.z = clamp(global_position.z, -40, 20)
	
	var target_tilt = input_dir.x * max_tilt_angle
	body_mesh.rotation.z = lerp_angle(body_mesh.rotation.z, target_tilt, 10*delta)
	
	if Input.is_action_pressed("focus"):
		move_speed = def_move_speed / 2
	else:
		move_speed = def_move_speed
	
	if Input.is_action_pressed("shoot") && bullet_timer.is_stopped():
		shoot(delta)
	
	move_and_slide()


func get_move_inputs():
	input_dir = Input.get_vector("move_left", "move_right", "move_forward", "move_back")
	var dir = (transform.basis * Vector3(input_dir.x, 0, input_dir.y)).normalized()
	if dir:
		velocity.x = dir.x * move_speed
		velocity.z = dir.z * move_speed
	else:
		velocity.x = move_toward(velocity.x, 0, move_speed)
		velocity.z = move_toward(velocity.z, 0, move_speed)


func shoot(delta):
	bullet_timer.start()
	var bullet = bullet_scene.instantiate()
	get_tree().current_scene.add_child(bullet)
	bullet.global_position = shoot_point.global_position
	bullet.mesh.scale *=4
	bullet.launch(-shoot_point.global_transform.basis.z)
