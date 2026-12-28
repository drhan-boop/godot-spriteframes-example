extends Node2D

const SKINS = [
	preload("res://characters/robots/ember.tscn"),
	preload("res://characters/robots/nova.tscn"),
	preload("res://characters/robots/tidal.tscn")
]
const CLIPS = [&"idle", &"run", &"jump"]
const LIME = Color("d0fc75")
const DIM = Color("b9b6d3")
var actors: Array[AnimatedSprite2D] = []
var frozen := false
var slow := false

func _ready() -> void:
	for i in range(SKINS.size()):
		var actor: AnimatedSprite2D = SKINS[i].instantiate()
		add_child(actor)
		actor.position = Vector2(184 + 296 * i, 209)
		actor.scale = Vector2(6, 6)
		actors.append(actor)
	set_clips(-1)

# Pass -1 to compare the three different clips.
func set_clips(index: int) -> void:
	for i in range(actors.size()):
		var actor := actors[i]
		actor.stop()
		actor.play(CLIPS[i if index < 0 else index])
		actor.speed_scale = 0.0 if frozen else (0.25 if slow else 1.0)

func _unhandled_key_input(event: InputEvent) -> void:
	if not event is InputEventKey or not event.pressed or event.echo:
		return
	match event.keycode:
		KEY_0, KEY_1, KEY_2, KEY_3:
			set_clips(event.keycode - KEY_1)
		KEY_SPACE, KEY_S:
			if event.keycode == KEY_SPACE:
				frozen = not frozen
			else:
				slow = not slow
			for actor in actors:
				actor.speed_scale = 0.0 if frozen else (0.25 if slow else 1.0)
		KEY_R:
			for actor in actors:
				var clip := actor.animation
				actor.stop()
				actor.play(clip)

func _process(_delta: float) -> void:
	queue_redraw()

func label_at(x: float, y: float, message: String, size: int, color: Color) -> void:
	draw_string(ThemeDB.fallback_font, Vector2(x, y), message, HORIZONTAL_ALIGNMENT_LEFT, -1, size, color)

func _draw() -> void:
	label_at(44, 50, "SpriteFrames   /   Timing lab", 29, Color.WHITE)
	label_at(768, 48, "PAUSED" if frozen else ("0.25x   SLOW" if slow else "1x   PLAYBACK"), 17, LIME)
	for i in range(actors.size()):
		var actor := actors[i]
		var clip := actor.animation
		var frames := actor.sprite_frames
		var fps := frames.get_animation_speed(clip)
		var x := 50 + i * 296
		draw_rect(Rect2(x, 80, 268, 308), Color("24263d"))
		label_at(x + 18, 112, clip.to_upper(), 19, LIME)
		label_at(x + 168, 112, "%d FPS" % fps, 17, DIM)
		var count := frames.get_frame_count(clip)
		var total := 0.0
		for j in range(count):
			total += frames.get_frame_duration(clip, j)
		var left := float(x + 18)
		for j in range(count):
			var width := 232.0 * frames.get_frame_duration(clip, j) / total
			draw_rect(Rect2(left, 309, width - 3, 15), LIME if j == actor.frame else Color("555a7a"))
			left += width
		var ms := 1000.0 * frames.get_frame_duration(clip, actor.frame) / fps
		label_at(x + 18, 361, "Frame %d / %d      %d ms" % [actor.frame + 1, count, roundi(ms)], 17, Color.WHITE)
	label_at(50, 440, "0   Compare      1   Idle      2   Run      3   Jump      R   Replay      S   Slow      Space   Pause", 18, DIM)
