class_name Scorer
extends Node

static var selection_enabled: bool = true

var selected_tiles: Array[MemoryTile]

@onready var reveal_timer: Timer = $RevealTimer


func _ready() -> void:
	SignalHub.on_tile_selected.connect(on_tile_selected)
	SignalHub.on_level_exit.connect(on_level_exit)
	
	
func process_pairs() -> void:
	if selected_tiles.size() != 2: return
	
	selection_enabled = false
	reveal_timer.start()
	
	
func on_tile_selected(tile: MemoryTile):
	if !selection_enabled: return
	if tile in selected_tiles: return
	
	selected_tiles.append(tile)
	process_pairs()


func _on_reveal_timer_timeout() -> void:
	for tile in selected_tiles:
		tile.reveal(false)
		
	selected_tiles.clear()
	selection_enabled = true


func on_level_exit() -> void:
	reveal_timer.stop()
	selected_tiles.clear()
	selection_enabled = true
