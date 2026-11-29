extends Node3D


var worldMousePosition: Vector3
var viewport
var camera


func _ready() -> void:
	viewport = get_viewport()
	camera = viewport.get_camera_3d()

func get_world_mouse_position():
	var mousePosition = viewport.get_mouse_position()
	var mousePlane = Plane(Vector3(0,1,0),1) # creates a plane at 0,0,0. Vector defines its normal. last zero is distance from origin towards normal direction
	var mouse3dPosition = mousePlane.intersects_ray(camera.project_ray_origin(mousePosition), camera.project_ray_normal(mousePosition))
	
	return(mouse3dPosition)

func _process(_delta: float) -> void:
	worldMousePosition = get_world_mouse_position()
	
	position.x = worldMousePosition.snappedf(2.0).x
	position.z = worldMousePosition.snappedf(2.0).z
	#print (position) # DEBUG
