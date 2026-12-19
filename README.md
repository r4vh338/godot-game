# godot-game

一个用 [Godot 4.8](https://godotengine.org/) 开发的 3D 游戏项目，由 li 与 Muse 共同开发。

## 项目状态

🚧 开发中 —— 已有基础场景（一栋建筑）和第一人称玩家控制器，玩法方向待定。

## 已实现

- 第一人称玩家控制器（`scripts/player_controller.gd`）
  - WASD / 方向键移动
  - 鼠标转动视角
  - 空格跳跃
- 基础 3D 场景：建筑模型、平行光、静态碰撞体

## 运行方式

1. 安装 Godot 4.8（stable）
2. 克隆本仓库
3. 用 Godot 打开 `project.godot`
4. 在场景中添加玩家：新建 `CharacterBody3D`，挂载 `scripts/player_controller.gd`，子节点添加 `CollisionShape3D`（胶囊形状）和 `Head`（Node3D）> `Camera3D`
5. 按 F6 / 运行按钮开始试玩

## 协作方式

- **li**：手机 Godot 编辑器摆场景、试玩、推送修改
- **Muse**：编写 GDScript、修改场景、验证后推送到本仓库

## 待办

- [ ] 确定玩法方向（探索 / 恐怖 / 射击 / 跑酷）
- [ ] 触屏虚拟摇杆（手机试玩）
- [ ] 场景完善与光照优化

## 许可证

暂未定。
