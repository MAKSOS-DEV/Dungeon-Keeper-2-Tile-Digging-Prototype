extends CharacterBody3D

#Referecnes -------------------------------------------------------------------||
@onready var pivot := $CamPivot
@onready var camera := $CamPivot/Camera3D

#Exposed Vars -----------------------------------------------------------------||
@export var minZoom := 50.0
@export var maxZoom := 90.0

#Constants --------------------------------------------------------------------||
const SPEED = 17.0
const ROTATIONSPEED = 0.05
const ZOOMSPEED = 4.0

func _process(_delta: float) -> void:
	pass

func _physics_process(_delta: float) -> void:
	if Input.is_action_just_pressed("pause"):
		get_tree().quit()

	if Input.is_action_pressed("rotateLeft"):
		pivot.rotation.y += ROTATIONSPEED
	if Input.is_action_pressed("rotateRight"):
		pivot.rotation.y += -ROTATIONSPEED

	if Input.is_action_just_pressed("zoomIn"):
		camera.fov = clamp(camera.fov - ZOOMSPEED, minZoom, maxZoom)
		print(camera.fov)
	if Input.is_action_just_pressed("zoomOut"):
		camera.fov = clamp(camera.fov + ZOOMSPEED, minZoom, maxZoom)
		print(camera.fov)


	var input_dir := Input.get_vector("moveLeft", "moveRight", "moveForward", "moveBackward")
	var direction = (pivot.transform.basis * Vector3(input_dir.x, 0, input_dir.y)).normalized()
	if direction:
		velocity.x = direction.x * SPEED
		velocity.z = direction.z * SPEED
	else:
		velocity.x = move_toward(velocity.x, 0, SPEED)
		velocity.z = move_toward(velocity.z, 0, SPEED)

	move_and_slide()
