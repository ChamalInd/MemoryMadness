extends TextureRect


func _ready() -> void:
	random_item_image()
	run_me()


func random_item_image() -> void:
	texture = ImageManager.get_random_item_image()
	

func get_random_spin_time() -> float:
	return randf_range(1.0, 2.0)
	
	
func get_random_rotation() -> float:
	return deg_to_rad(randf_range(-360.0, 360.0))
	
	
func run_me() -> void:
	var tween: Tween = create_tween()
	#tween.set_loops()
	tween.tween_property(self, "scale", Vector2(0.05, 0.05), 1.0)
	tween.tween_callback(random_item_image)
	tween.tween_property(self, "scale", Vector2(1.0, 1.0), 1.0)
	tween.tween_property(self, "rotation", get_random_rotation(), get_random_spin_time())
	tween.tween_interval(0.05)
	tween.tween_callback(run_me)
