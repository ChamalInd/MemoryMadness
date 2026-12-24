extends Control

@export var tile_scene: PackedScene

@onready var tile_grid: GridContainer = $HBoxContainer/TileGrid
@onready var pairs_label: Label = $HBoxContainer/VBoxContainer/HBoxContainer2/PairsLabel


func _ready() -> void:
	SignalHub.on_level_selected.connect(on_level_selected)


func on_level_selected(level_selected: LevelSetting) -> void:
	var lds: LevelDataSelector = LevelDataSelector.new()
	var selected_images: Array[Texture2D] = lds.get_images_for_level(level_selected)
	var tile_frame: Texture2D = ImageManager.get_random_frame_image()
	
	tile_grid.columns = level_selected.cols
	pairs_label.text = "0 / %d" % level_selected.total_pairs
	
	for i in range(level_selected.total_tiles):
		var new_tile: MemoryTile = tile_scene.instantiate()
		tile_grid.add_child(new_tile)
		new_tile.setup(selected_images[i], tile_frame)
		

func _on_exit_button_pressed() -> void:
	for child in tile_grid.get_children():
		child.queue_free()
		
	SignalHub.emit_on_level_exit()
