extends Camera2D

var border_rect
	
func update_limits():
	if border_rect:
		limit_left = border_rect.position.x
		limit_right = border_rect.position.x + border_rect.size.x
