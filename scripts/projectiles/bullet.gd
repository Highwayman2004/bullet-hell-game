extends Area3D

@onready var mesh = $Mesh

var move_speed = 50

var direction = Vector3.ZERO

func _ready() -> void:
	pass # Replace with function body.

func launch(move_direction: Vector3):
	direction = move_direction.normalized()

func _physics_process(delta: float) -> void:
	global_position += direction * move_speed * delta

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func _on_visible_on_screen_notifier_3d_screen_exited() -> void:
	queue_free()


func _on_body_entered(body: Node3D) -> void:
	if body.is_in_group("enemies"):
		body.queue_free()
		queue_free()
	else:
		queue_free()
