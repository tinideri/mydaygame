@tool
extends EditorScript

const ASSET_FOLDER := "res://VNB Low Poly Home Set/"

func _run():
	var dir := DirAccess.open(ASSET_FOLDER)

	if dir == null:
		return

	process_folder(ASSET_FOLDER)

func process_folder(path: String):
	var dir := DirAccess.open(path)

	if dir == null:
		return

	dir.list_dir_begin()
	var file := dir.get_next()

	while file != "":
		var full_path := path + "/" + file

		if dir.current_is_dir() and not file.begins_with("."):
			process_folder(full_path)

		elif file.ends_with(".tscn"):
			process_scene(full_path)

		file = dir.get_next()

	dir.list_dir_end()

func process_scene(scene_path: String):
	var packed := load(scene_path) as PackedScene

	if packed == null:
		return

	var root := packed.instantiate()
	var changed := add_collision_to_meshes(root, root)

	if changed:
		var new_packed := PackedScene.new()
		new_packed.pack(root)
		ResourceSaver.save(new_packed, scene_path)

func add_collision_to_meshes(node: Node, scene_root: Node) -> bool:
	var changed := false

	if node is MeshInstance3D:
		if node.mesh != null and not has_child_named(node, "AutoCollision"):
			var body := StaticBody3D.new()
			body.name = "AutoCollision"

			var collision := CollisionShape3D.new()
			collision.name = "CollisionShape3D"
			collision.shape = node.mesh.create_trimesh_shape()

			body.add_child(collision)
			node.add_child(body)

			body.owner = scene_root
			collision.owner = scene_root

			changed = true

	for child in node.get_children():
		if add_collision_to_meshes(child, scene_root):
			changed = true

	return changed

func has_child_named(node: Node, child_name: String) -> bool:
	for child in node.get_children():
		if child.name == child_name:
			return true

	return false
