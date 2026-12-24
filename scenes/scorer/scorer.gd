class_name Scorer
extends Node

static var selection_enabled: bool = true

var selected_tiles: Array[MemoryTile]
var pairs_made: int = 0
var moves_made: int = 0
var target_pairs: int = 0

@onready var reveal_timer: Timer = $RevealTimer
@onready var pair_sound: AudioStreamPlayer2D = $PairSound


func _ready() -> void:
	SignalHub.on_tile_selected.connect(on_tile_selected)
	SignalHub.on_level_exit.connect(on_level_exit)
	

func clear_new_game(pairs: int) -> void:
	selection_enabled = true
	selected_tiles.clear()
	pairs_made = 0
	moves_made = 0
	target_pairs = pairs


func get_pair_string() -> String:
	return "%d / %d" % [pairs_made, target_pairs]
	

func check_on_pairs() -> void:
	if !selected_tiles[0].matches_other_tiles(selected_tiles[1]): return
	selected_tiles[0].kill_on_pair()
	selected_tiles[1].kill_on_pair()
	pairs_made += 1
	
	pair_sound.play()
	SignalHub.emit_on_pairs_made(get_pair_string())
	

func check_game_over() -> void:
	if pairs_made != target_pairs:
		selection_enabled = true
		return
	
	selection_enabled = false
	SignalHub.emit_on_game_over(moves_made)

	
func process_pairs() -> void:
	if selected_tiles.size() != 2: return
	
	moves_made += 1
	SignalHub.emit_on_move_made(moves_made)
	selection_enabled = false
	reveal_timer.start()
	check_on_pairs()
	
	
func on_tile_selected(tile: MemoryTile):
	if !selection_enabled: return
	if tile in selected_tiles: return
	
	selected_tiles.append(tile)
	process_pairs()


func _on_reveal_timer_timeout() -> void:
	for tile in selected_tiles:
		tile.reveal(false)
		
	selected_tiles.clear()
	check_game_over()


func on_level_exit() -> void:
	reveal_timer.stop()
