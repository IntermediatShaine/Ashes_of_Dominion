extends TestCase
## The PixelLab main village ground map (assets/pixellab/maps/main_village):
## the exported scene opens, builds one native TileMapLayer from the export's
## manifest, and every terrain tileset it names is present. Nothing in the game
## uses this scene yet; this only guards the imported files.

const MAP_SCENE := "res://assets/pixellab/maps/main_village/main_village_map.tscn"
const MANIFEST := "res://assets/pixellab/maps/main_village/engine-map.json"

var _scene: Node = null


func after_each() -> void:
	if _scene != null and is_instance_valid(_scene):
		_scene.free()
	_scene = null


func _manifest() -> Dictionary:
	var file := FileAccess.open(MANIFEST, FileAccess.READ)
	assert_true(file != null, "the export manifest can be opened")
	if file == null:
		return {}
	var parsed = JSON.parse_string(file.get_as_text())
	assert_true(parsed is Dictionary, "the export manifest is valid JSON")
	return parsed if parsed is Dictionary else {}


func test_manifest_describes_a_16px_ground_only_map() -> void:
	var manifest := _manifest()
	assert_eq(int(manifest.get("tileSize", {}).get("width", 0)), 16)
	assert_eq(int(manifest.get("tileSize", {}).get("height", 0)), 16)
	assert_eq((manifest.get("objects", []) as Array).size(), 0, "ground only: no placed objects")
	var legacy: Dictionary = manifest.get("legacyTerrain", {})
	assert_eq((legacy.get("terrains", []) as Array).size(), 9, "nine terrains")
	for layer in legacy.get("layers", []):
		var path := String(layer.get("image", ""))
		assert_true(path.begins_with("res://assets/pixellab/maps/main_village/"), path)
		assert_true(ResourceLoader.exists(path), "tileset image exists: " + path)


func test_scene_builds_the_ground_tile_layer() -> void:
	var manifest := _manifest()
	var expected_cells := 0
	for layer in manifest.get("legacyTerrain", {}).get("layers", []):
		expected_cells += (layer.get("placements", []) as Array).size()
	assert_true(expected_cells > 16000, "the manifest places a full map of tiles")

	var packed: PackedScene = load(MAP_SCENE)
	assert_true(packed != null, "the map scene loads")
	if packed == null:
		return
	_scene = packed.instantiate()
	tree.root.add_child(_scene)
	await tree.process_frame

	var layers := _scene.get_node_or_null("Tile Layers")
	assert_true(layers != null, "the builder created the tile layers")
	if layers == null:
		return
	var ground: TileMapLayer = null
	for child in layers.get_children():
		if child is TileMapLayer:
			ground = child
			break
	assert_true(ground != null, "there is a native TileMapLayer")
	if ground == null:
		return
	assert_eq(ground.tile_set.tile_size, Vector2i(16, 16))
	assert_eq(ground.get_used_cells().size(), expected_cells, "every exported tile is placed")
	var used := ground.get_used_rect()
	assert_eq(used.size, Vector2i(127, 127), "the export draws 127 x 127 tiles")
