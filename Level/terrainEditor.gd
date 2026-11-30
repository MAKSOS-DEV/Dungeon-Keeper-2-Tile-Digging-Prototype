extends MeshInstance3D

var mdt = MeshDataTool.new()

func _ready() -> void:
	mdt.create_from_surface(mesh, 0)

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
