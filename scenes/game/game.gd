extends Control

@export var tile_scene: PackedScene

@onready var tile_grid: GridContainer = $HBoxContainer/TileGrid
@onready var moves_label: Label = $HBoxContainer/VBoxContainer/HBoxContainer/MovesLabel
@onready var pairs_label: Label = $HBoxContainer/VBoxContainer/HBoxContainer2/PairsLabel
@onready var scorer: Scorer = $Scorer
@onready var game_over_ui: PanelContainer = $MarginContainer/GameOverUI


func _ready() -> void:
	SignalHub.on_level_selected.connect(on_level_selected)
	SignalHub.on_pairs_made.connect(on_pairs_made)
	SignalHub.on_move_made.connect(on_move_made)


func on_level_selected(level_selected: LevelSetting) -> void:
	var lds: LevelDataSelector = LevelDataSelector.new()
	var selected_images: Array[Texture2D] = lds.get_images_for_level(level_selected)
	var tile_frame: Texture2D = ImageManager.get_random_frame_image()
	
	tile_grid.columns = level_selected.cols
	pairs_label.text = "0 / %d" % level_selected.total_pairs
	scorer.clear_new_game(level_selected.total_pairs)
	
	for i in range(level_selected.total_tiles):
		var new_tile: MemoryTile = tile_scene.instantiate()
		tile_grid.add_child(new_tile)
		new_tile.setup(selected_images[i], tile_frame)


func on_pairs_made(pair_text: String) -> void:
	pairs_label.text = pair_text


func on_move_made(moves: int) -> void:
	moves_label.text = "%03d" % moves


func _on_exit_button_pressed() -> void:
	for child in tile_grid.get_children():
		child.queue_free()
		
	SignalHub.emit_on_level_exit()
