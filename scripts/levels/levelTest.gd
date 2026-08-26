extends Node

@export var spawnPoints: Array[Node3D] = []
@export var waypoints: Array[Node3D] = []
@export var enemies: Array[PackedScene] = []

var spawned_enemies = []
var escape_directions: Array[Vector3] = [Vector3.RIGHT, Vector3.LEFT]

@onready var level_timer: Timer = $LevelTimer

var elapsed_time = 0.0

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	for enemy in spawned_enemies:
		if is_instance_valid(enemy):
			enemy.tree_exited.connect(func(): enemies.erase(enemy))
	level_timer.start()


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	elapsed_time = $LevelTimer.wait_time - $LevelTimer.time_left


func _physics_process(delta: float) -> void:
	var wave_one_enemies = 2
	wave_one(delta, wave_one_enemies)
	

func wave_one(delta, max_enemies):
	var wave_one_spawned = false
	#var wave_enemies = []
	if elapsed_time >= 5.0:
		for i in max_enemies:
			if spawned_enemies.size() >= max_enemies:
				wave_one_spawned = true
			
			if wave_one_spawned == false:
				spawn_enemy_for_waypoint(0, i)
				var enemy = spawned_enemies[i]
				if i < waypoints.size() and is_instance_valid(enemy):
					enemy.move_to(waypoints[i].global_position, delta)
					
	#if elapsed_time >= 15.0:
		#if not spawned_enemies
		


func spawn_enemy_for_waypoint(enemy_index: int, spawnpoint_index: int):
	var enemy = enemies[enemy_index].instantiate()
	#get_tree().current_scene.add_child(enemy)
	add_child(enemy)
	enemy.add_to_group("enemies")
	enemy.global_position = spawnPoints[spawnpoint_index].global_position
	spawned_enemies.append(enemy)
	#enemy.move_to(waypoints[waypoint_index].global_position, delta)
