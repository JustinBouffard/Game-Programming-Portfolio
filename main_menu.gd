extends Control


func _ready() -> void:
	resized.connect(_update_layout)
	get_window().size_changed.connect(_update_scale)
	_update_scale()
	_update_layout()


func _update_scale() -> void:
	var window := get_window()
	if window.size.x <= 0 or window.size.y <= 0:
		return
	var base_size := window.content_scale_size
	var scale_factor := maxf(1.0, maxf(float(base_size.x) / window.size.x, float(base_size.y) / window.size.y))
	if not is_equal_approx(window.content_scale_factor, scale_factor):
		window.content_scale_factor = scale_factor


func _update_layout() -> void:
	$Leaves.position = Vector2(size.x / 2.0, -20.0)
	$Leaves.emission_rect_extents = Vector2(size.x / 2.0, 20.0)
	var narrow := size.x < 850.0
	$Margin/Layout/Header/TopSpacer.custom_minimum_size.y = $QuitButton.get_combined_minimum_size().y
	$Margin/Layout/Header/TopSpacer.visible = size.x < 550.0
	for card in $Margin/Layout/Scroll/GameList.get_children():
		var content: BoxContainer = card.get_node("Content")
		content.vertical = narrow
		content.get_node("Thumbnail").custom_minimum_size.x = minf(320.0, maxf(0.0, size.x - 120.0)) if narrow else 320.0
		content.get_node("Info").custom_minimum_size.x = minf(360.0, maxf(0.0, size.x - 120.0)) if narrow else 360.0
	$Margin/Layout/Header/TitleLabel.add_theme_font_size_override("font_size", 32 if narrow else 42)
	$Margin/Layout/Footer.add_theme_constant_override("separation", 12 if narrow else 32)
	for link in $Margin/Layout/Footer.get_children():
		link.add_theme_font_size_override("font_size", 12 if narrow else 15)


func _on_quit_button_pressed() -> void:
	get_tree().quit()
