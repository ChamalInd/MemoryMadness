class_name MemoryTile
extends TextureButton

@onready var frame_image: TextureRect = $FrameImage
@onready var item_image: TextureRect = $ItemImage


func _ready() -> void:
	reveal(false)


func setup(item_texture: Texture2D, frame_texture: Texture2D) -> void:
	item_image.texture = item_texture
	frame_image.texture = frame_texture
	
	
func reveal(r: bool) -> void:
	frame_image.visible = r
	item_image.visible = r


func _on_pressed() -> void:
	if !Scorer.selection_enabled: return
	reveal(true)
	SignalHub.emit_on_tile_selected(self)
