extends Node

const TILE_IMAGES: TileImagesHodler = preload("uid://uk8dxgrnrclr")


func get_random_item_image() -> Texture2D:
	return TILE_IMAGES.tile_images.pick_random()
	
	
func shuffle_images() -> void:
	TILE_IMAGES.tile_images.shuffle()
	

func get_image_at_index(index: int) -> Texture2D:
	if (index < 0 or index > TILE_IMAGES.tile_images.size()):
		printerr("Index issue: %d" % index)
		
	return TILE_IMAGES.tile_images[index]
