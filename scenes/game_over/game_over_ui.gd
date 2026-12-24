extends PanelContainer

@onready var label_2: Label = $VBoxContainer/Label2


func _ready() -> void:
	SignalHub.on_game_over.connect(on_game_over)
	SignalHub.on_level_exit.connect(on_level_exit)


func on_game_over(moves: int) -> void:
	show()
	label_2.text = "YOU TOOK %d MOVES, WELL DONE!" % moves

func on_level_exit() -> void:
	hide()
