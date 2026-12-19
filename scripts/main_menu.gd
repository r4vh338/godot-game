extends Control
## 开场界面 v2.1：入场动画（标题浮现、按钮依次滑入）、
## 背景渐变呼吸、按钮悬停放大、点击缩放。
## 修复 v2 的标题浮动：改为围绕基准位置浮动，不再每帧累加位移
## （累加会随帧率漂移）；基准位置等容器布局稳定后再取。

@onready var title: Label = $Center/VBox/Title
@onready var subtitle: Label = $Center/VBox/Subtitle
@onready var start_btn: Button = $Center/VBox/StartButton
@onready var quit_btn: Button = $Center/VBox/QuitButton
@onready var bg: ColorRect = $Background

var _t := 0.0
var _title_base_y := 0.0
var _base_ready := false
var _subtitle_text := ""

func _ready() -> void:
	_subtitle_text = subtitle.text
	# 初始状态：全部透明，标题略缩小
	for n in [title, subtitle, start_btn, quit_btn]:
		n.modulate.a = 0.0
	title.scale = Vector2(0.85, 0.85)
	for b in [start_btn, quit_btn]:
		b.mouse_entered.connect(_on_btn_hover.bind(b, true))
		b.mouse_exited.connect(_on_btn_hover.bind(b, false))
	# 等容器布局完成一帧后，再取基准位置和中心点，
	# 否则 size/position 可能还是 0 或未排版的值
	await get_tree().process_frame
	_refresh_pivots()
	_title_base_y = title.position.y
	_base_ready = true
	_play_intro()

func _refresh_pivots() -> void:
	title.pivot_offset = title.size / 2.0
	for b in [start_btn, quit_btn]:
		b.pivot_offset = b.size / 2.0

func _play_intro() -> void:
	var tw := create_tween().set_parallel(true)
	# 标题：淡入 + 放大回弹
	tw.tween_property(title, "modulate:a", 1.0, 0.8).set_delay(0.2)
	tw.tween_property(title, "scale", Vector2.ONE, 0.9).set_delay(0.2) \
		.set_trans(Tween.TRANS_BACK).set_ease(Tween.EASE_OUT)
	# 副标题
	tw.tween_property(subtitle, "modulate:a", 1.0, 0.6).set_delay(0.7)
	# 按钮依次滑入：先记基准位置，下移后滑回基准
	for i in 2:
		var b: Button = [start_btn, quit_btn][i]
		var base_y := b.position.y
		b.position.y = base_y + 30.0
		var delay := 1.0 + i * 0.18
		tw.tween_property(b, "modulate:a", 1.0, 0.5).set_delay(delay)
		tw.tween_property(b, "position:y", base_y, 0.5).set_delay(delay) \
			.set_trans(Tween.TRANS_CUBIC).set_ease(Tween.EASE_OUT)

func _process(delta: float) -> void:
	# 背景深蓝渐变缓慢呼吸
	_t += delta
	var k := (sin(_t * 0.6) + 1.0) / 2.0
	bg.color = Color(0.03 + 0.03 * k, 0.04 + 0.02 * k, 0.08 + 0.06 * k, 1.0)
	# 标题轻微上下浮动：围绕基准位置 ±4px，与帧率无关
	if _base_ready and title.modulate.a >= 1.0:
		title.position.y = _title_base_y + sin(_t * 1.6) * 4.0

func _on_btn_hover(b: Button, entered: bool) -> void:
	var tw := create_tween()
	tw.tween_property(b, "scale", Vector2(1.06, 1.06) if entered else Vector2.ONE, 0.15) \
		.set_trans(Tween.TRANS_CUBIC).set_ease(Tween.EASE_OUT)

func _on_start_pressed() -> void:
	var tw := create_tween()
	tw.tween_property(start_btn, "scale", Vector2(0.94, 0.94), 0.08)
	tw.tween_property(start_btn, "scale", Vector2.ONE, 0.12)
	# 主场景还没接入，先给可见反馈，别让按钮像没反应
	# TODO: 主场景定下来后换成跳转
	# get_tree().change_scene_to_file("res://scenes/main.tscn")
	subtitle.text = "主场景待接入，先定玩法方向"
	var hint := create_tween()
	hint.tween_interval(1.6)
	hint.tween_callback(func() -> void: subtitle.text = _subtitle_text)

func _on_quit_pressed() -> void:
	var tw := create_tween()
	tw.tween_property(self, "modulate:a", 0.0, 0.35)
	tw.tween_callback(get_tree().quit)
