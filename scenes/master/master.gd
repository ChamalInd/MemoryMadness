extends Control

@onready var main: Control = $Main
@onready var game: Control = $Game


func _ready() -> void:
	SignalHub.on_level_selected.connect(on_level_selected)
	SignalHub.on_level_exit.connect(on_level_exit)
	
	on_level_exit()


func on_level_selected(_level_selected: LevelSetting) -> void:
	show_game(true)
	

func on_level_exit() -> void:
	show_game(false)
	

func show_game(s: bool) -> void:
	game.visible = s
	main.visible = !s
