extends Control
## 开场界面：标题 + 开始游戏 / 退出按钮

func _on_start_pressed() -> void:
	# TODO: 玩法场景定下来后，把这里换成主场景路径
	# get_tree().change_scene_to_file("res://scenes/main.tscn")
	print("开始游戏（主场景待接入）")

func _on_quit_pressed() -> void:
	get_tree().quit()
