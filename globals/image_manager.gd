extends Node

const TILE_IMAGES: TileImagesHodler = preload("uid://uk8dxgrnrclr")


func get_random_item_image() -> Texture2D:
	return TILE_IMAGES.tile_images.pick_random()
