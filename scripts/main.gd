extends Node2D

const MOVE_SPEED := 230.0
const JOYSTICK_RADIUS := 58.0

var player_position := Vector2(820.0, 620.0)
var move_vector := Vector2.ZERO
var active_touch := -1
var touch_origin := Vector2.ZERO
var action_text := "Welcome to your new neighborhood"
var action_timer := 0.0

func _process(delta: float) -> void:
	if active_touch == -1:
		move_vector = Input.get_vector("ui_left", "ui_right", "ui_up", "ui_down")
	player_position += move_vector * MOVE_SPEED * delta
	player_position.x = clampf(player_position.x, 80.0, 1520.0)
	player_position.y = clampf(player_position.y, 80.0, 1120.0)
	action_timer = maxf(0.0, action_timer - delta)
	queue_redraw()

func _input(event: InputEvent) -> void:
	if event is InputEventScreenTouch:
		if event.pressed:
			var screen_size := get_viewport_rect().size
			if event.position.x > screen_size.x * 0.72 and event.position.y > screen_size.y * 0.62:
				_interact()
			elif event.position.x < screen_size.x * 0.58 and active_touch == -1:
				active_touch = event.index
				touch_origin = event.position
				_update_touch_vector(event.position)
		elif event.index == active_touch:
			active_touch = -1
			move_vector = Vector2.ZERO
	elif event is InputEventScreenDrag and event.index == active_touch:
		_update_touch_vector(event.position)

func _update_touch_vector(position: Vector2) -> void:
	move_vector = ((position - touch_origin) / JOYSTICK_RADIUS).limit_length(1.0)

func _interact() -> void:
	action_text = "A peaceful place to begin a new life"
	action_timer = 2.5

func _draw() -> void:
	var viewport_size := get_viewport_rect().size
	var camera_offset := viewport_size * 0.5 - player_position

	draw_rect(Rect2(Vector2.ZERO, viewport_size), Color("#9eae8b"))
	for x in range(-2, 11):
		for y in range(-2, 9):
			var world := Vector2(x * 200.0, y * 160.0) + camera_offset
			var shade := Color("#a8b895") if (x + y) % 2 == 0 else Color("#9eae8b")
			draw_rect(Rect2(world, Vector2(200, 160)), shade)

	_draw_road(Vector2(0, 430) + camera_offset, Vector2(1600, 92))
	_draw_road(Vector2(620, 0) + camera_offset, Vector2(92, 1200))
	draw_rect(Rect2(Vector2(0, 420) + camera_offset, Vector2(1600, 8)), Color("#d7d1bd"))
	draw_rect(Rect2(Vector2(0, 524) + camera_offset, Vector2(1600, 8)), Color("#d7d1bd"))
	draw_rect(Rect2(Vector2(612, 0) + camera_offset, Vector2(8, 1200)), Color("#d7d1bd"))
	draw_rect(Rect2(Vector2(716, 0) + camera_offset, Vector2(8, 1200)), Color("#d7d1bd"))

	_draw_building(Vector2(330, 280) + camera_offset, Vector2(190, 130), Color("#d9b99a"), "HOME")
	_draw_building(Vector2(1030, 280) + camera_offset, Vector2(210, 135), Color("#d5c4a5"), "HOME")
	_draw_building(Vector2(1010, 760) + camera_offset, Vector2(220, 145), Color("#d9d1bd"), "CORNER SHOP")
	_draw_building(Vector2(310, 790) + camera_offset, Vector2(190, 130), Color("#c8b6a0"), "COMMUNITY")
	draw_rect(Rect2(Vector2(790, 850) + camera_offset, Vector2(360, 190)), Color("#89a77c"))
	draw_circle(Vector2(890, 930) + camera_offset, 24, Color("#557b52"))
	draw_circle(Vector2(1060, 895) + camera_offset, 28, Color("#557b52"))
	draw_circle(Vector2(1000, 1000) + camera_offset, 22, Color("#557b52"))

	for tree in [Vector2(180, 180), Vector2(500, 210), Vector2(1260, 180), Vector2(260, 1010), Vector2(1320, 980)]:
		_draw_tree(tree + camera_offset)
	_draw_person(Vector2(760, 510) + camera_offset, Color("#d68b68"))
	_draw_person(Vector2(920, 690) + camera_offset, Color("#7589ad"))
	_draw_person(player_position + camera_offset, Color("#3f668c"), true)

	draw_rect(Rect2(18, 16, 300, 58), Color(0.08, 0.12, 0.13, 0.78), true, 12)
	_draw_text("ANOTHER LIFE", Vector2(34, 41), 17, Color("#f4eee2"))
	_draw_text("A new day in the city", Vector2(34, 61), 12, Color("#c8d6c2"))
	draw_circle(Vector2(78, viewport_size.y - 82), JOYSTICK_RADIUS, Color(0.08, 0.12, 0.13, 0.28))
	draw_circle(Vector2(78, viewport_size.y - 82) + move_vector * 28.0, 23, Color(0.95, 0.94, 0.86, 0.82))
	draw_circle(Vector2(viewport_size.x - 78, viewport_size.y - 82), 42, Color("#bd8c61"))
	draw_circle(Vector2(viewport_size.x - 78, viewport_size.y - 82), 34, Color("#d5a474"))
	_draw_text("互动", Vector2(viewport_size.x - 96, viewport_size.y - 76), 17, Color("#30251d"))
	if action_timer > 0.0:
		draw_rect(Rect2(viewport_size.x * 0.5 - 190, 88, 380, 42), Color(0.08, 0.12, 0.13, 0.82), true, 10)
		_draw_text(action_text, Vector2(viewport_size.x * 0.5 - 170, 115), 15, Color("#fff4df"))

func _draw_road(position: Vector2, size: Vector2) -> void:
	draw_rect(Rect2(position, size), Color("#777d78"))
	if size.x > size.y:
		draw_rect(Rect2(position + Vector2(0, size.y * 0.5 - 2), Vector2(size.x, 4)), Color("#d8d0b6"))
	else:
		draw_rect(Rect2(position + Vector2(size.x * 0.5 - 2, 0), Vector2(4, size.y)), Color("#d8d0b6"))

func _draw_building(center: Vector2, size: Vector2, wall: Color, label: String) -> void:
	var base := Rect2(center - size * 0.5, size)
	draw_rect(Rect2(base.position + Vector2(8, 12), base.size), Color(0, 0, 0, 0.18))
	draw_rect(base, wall)
	draw_rect(Rect2(base.position + Vector2(10, 10), Vector2(base.size.x - 20, 18)), wall.darkened(0.18))
	draw_rect(Rect2(center.x - 22, center.y + 15, 44, 55), Color("#725b4a"))
	draw_rect(Rect2(center.x - size.x * 0.34, center.y - 18, 34, 30), Color("#8ca6a4"))
	draw_rect(Rect2(center.x + size.x * 0.18, center.y - 18, 34, 30), Color("#8ca6a4"))
	_draw_text(label, Vector2(center.x - size.x * 0.42, center.y - size.y * 0.5 - 8), 12, Color("#38443a"))

func _draw_tree(position: Vector2) -> void:
	draw_circle(position + Vector2(0, 20), 17, Color(0, 0, 0, 0.16))
	draw_rect(Rect2(position + Vector2(-5, -2), Vector2(10, 28)), Color("#725b43"))
	draw_circle(position + Vector2(0, -12), 25, Color("#567d55"))
	draw_circle(position + Vector2(-12, -19), 15, Color("#6d9360"))
	draw_circle(position + Vector2(12, -20), 15, Color("#789b69"))

func _draw_person(position: Vector2, clothing: Color, is_player := false) -> void:
	draw_circle(position + Vector2(0, 20), 14, Color(0, 0, 0, 0.2))
	draw_rect(Rect2(position + Vector2(-9, -2), Vector2(18, 26)), clothing)
	draw_circle(position + Vector2(0, -12), 10, Color("#e8bd9b"))
	draw_arc(position + Vector2(0, -12), 10, PI, TAU, 16, Color("#4c392f"), 4)
	if is_player:
		draw_circle(position + Vector2(0, -35), 4, Color("#fff0b3"))

func _draw_text(value: String, position: Vector2, font_size: int, color: Color) -> void:
	var font := ThemeDB.fallback_font
	if font != null:
		draw_string(font, position, value, HORIZONTAL_ALIGNMENT_LEFT, -1, font_size, color)
