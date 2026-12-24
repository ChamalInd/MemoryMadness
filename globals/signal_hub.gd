extends Node

signal on_level_selected(level_setting: LevelSetting)
signal on_level_exit
signal on_tile_selected(tile: MemoryTile)
signal on_pairs_made(pair_text: String)
signal on_move_made(moves: int)
signal on_game_over(moves: int)


func emit_on_level_selected(level_setting: LevelSetting) -> void:
	on_level_selected.emit(level_setting)
	

func emit_on_level_exit() -> void:
	on_level_exit.emit()


func emit_on_tile_selected(tile: MemoryTile) -> void:
	on_tile_selected.emit(tile)
	

func emit_on_pairs_made(pair_text: String) -> void:
	on_pairs_made.emit(pair_text)
	

func emit_on_move_made(moves: int) -> void:
	on_move_made.emit(moves)
	
	
func emit_on_game_over(moves: int) -> void:
	on_game_over.emit(moves)
