extends Control
## 开场界面 v2：入场动画（标题浮现、按钮依次滑入）、
## 背景渐变呼吸、按钮悬停放大、点击波纹感缩放

@onready var title: Label = $Center/VBox/Title
@onready var subtitle: Label = $Center/VBox/Subtitle
@onready var start_btn: Button = $Center/VBox/StartButton
@onready var quit_btn: Button = $Center/VBox/QuitButton
@onready var bg: ColorRect = $Background

var _t := 0.0

func _ready() -> void:
	# 初始状态：全部透明，标题略缩小，按钮下移
	for n in [title, subtitle, start_btn, quit_btn]:
		n.modulate.a = 0.0
	title.pivot_offset = title.size / 2.0
	title.scale = Vector2(0.85, 0.85)
	for b in [start_btn, quit_btn]:
		b.pivot_offset = b.size / 2.0
		b.position.y += 30.0
		b.mouse_entered.connect(_on_btn_hover.bind(b, true))
		b.mouse_exited.connect(_on_btn_hover.bind(b, false))
	_play_intro()

func _play_intro() -> void:
	var tw := create_tween().set_parallel(true)
	# 标题：淡入 + 放大回弹
	tw.tween_property(title, "modulate:a", 1.0, 0.8).set_delay(0.2)
	tw.tween_property(title, "scale", Vector2.ONE, 0.9).set_delay(0.2) \
		.set_trans(Tween.TRANS_BACK).set_ease(Tween.EASE_OUT)
	# 副标题
	tw.tween_property(subtitle, "modulate:a", 1.0, 0.6).set_delay(0.7)
	# 按钮依次滑入
	for i in 2:
		var b: Button = [start_btn, quit_btn][i]
		var delay := 1.0 + i * 0.18
		tw.tween_property(b, "modulate:a", 1.0, 0.5).set_delay(delay)
		tw.tween_property(b, "position:y", b.position.y - 30.0, 0.5).set_delay(delay) \
			.set_trans(Tween.TRANS_CUBIC).set_ease(Tween.EASE_OUT)

func _process(delta: float) -> void:
	# 背景深蓝渐变缓慢呼吸
	_t += delta
	var k := (sin(_t * 0.6) + 1.0) / 2.0
	bg.color = Color(0.03 + 0.03 * k, 0.04 + 0.02 * k, 0.08 + 0.06 * k, 1.0)
	# 标题轻微上下浮动
	if title.modulate.a >= 1.0:
		title.position.y += sin(_t * 1.6) * 0.15

func _on_btn_hover(b: Button, entered: bool) -> void:
	var tw := create_tween()
	tw.tween_property(b, "scale", Vector2(1.06, 1.06) if entered else Vector2.ONE, 0.15) \
		.set_trans(Tween.TRANS_CUBIC).set_ease(Tween.EASE_OUT)

func _on_start_pressed() -> void:
	var tw := create_tween()
	tw.tween_property(start_btn, "scale", Vector2(0.94, 0.94), 0.08)
	tw.tween_property(start_btn, "scale", Vector2.ONE, 0.12)
	# TODO: 主场景定下来后换成跳转
	# get_tree().change_scene_to_file("res://scenes/main.tscn")
	print("开始游戏（主场景待接入）")

func _on_quit_pressed() -> void:
	var tw := create_tween()
	tw.tween_property(self, "modulate:a", 0.0, 0.35)
	tw.tween_callback(get_tree().quit)
