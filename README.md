# VFP_Snake_Game

**方向键吃方块，蛇身越吃越长；支持双人、彩虹和穿墙模式。**

高三时用 Visual FoxPro 6.0 写的贪吃蛇，单表单 + 一个 Timer 驱动，带 1P/2P、彩虹模式、圈头（穿墙）模式。2026 年补了可移植的启动脚本、README 和自带运行时的 Windows 包。

![VFP](https://img.shields.io/badge/Visual%20FoxPro-6.0-blue)
![Windows](https://img.shields.io/badge/platform-Windows-lightgrey)
![Package](https://img.shields.io/badge/package-exe-success)

![游戏界面](images/hero.png)

## 这是什么

- 一个 542 × 588 的 VFP 表单：左边是棋盘，右边是 Start / END / RE 和三个模式开关。
- 蛇身是一串 `shape` 对象（`st01`、`st02`…），`Timer1` 每 200ms 推进一步，吃到食物长度 +1。
- 打包物 `my game.exe` 已经在仓库里，配 VFP 6 运行时就能直接跑。

## 能干什么

- **想玩一局**：Release 里的 exe 自带 VFP 6 运行时，解压即玩。
- **想双人对战**：勾选 `1P/2P`，P1 用方向键、P2 用 WASD。
- **想要花活**：`彩虹模式` 让蛇身循环变色，`圈头模式` 让蛇从墙的一侧穿到另一侧。
- **想读代码**：`src/暴食2.scx` 是全部逻辑，`src/mainc.prg` 是入口。
- **想重新打包**：`docs/getting-started.md` 有 VFP 里 BUILD EXE 的步骤。

## Quick Start

**直接玩（推荐）**

1. 从 [Release](https://github.com/1053278842/VFP_Snake_Game/releases) 下载 `Snake_Game-1.0.0.exe`
2. 双击，选一个空文件夹解压，自动运行 `Snake_Launcher.exe`

**从仓库里的打包物运行**

```powershell
# 需要 VFP6R.DLL / VFP6RCHS.DLL / VFP6RENU.DLL 和 my game.exe 同目录
.\packaged\"my game.exe"
```

运行时 DLL 在 Release 包里，仓库不重复提交（微软再分发组件）。

## 怎么玩

| 操作 | 说明 |
| --- | --- |
| `Start` | 开始 |
| `END` | 结束当前局 |
| `RE` | 重开 |
| 方向键 | P1 上 / 下 / 左 / 右 |
| `W` `A` `S` `D` | P2 上 / 左 / 下 / 右（勾选 1P/2P 后生效） |
| `R` | 切换速度（Timer 间隔 200ms ↔ 100ms） |

右侧两个颜色分别是 P1（红）和 P2（青）的长度、速度。

## 怎么实现的

```mermaid
flowchart LR
    A["Start 按钮"] --> B["Timer1 启动"]
    B --> C["移动蛇头<br/>判断方向"]
    C --> D{"吃到食物?"}
    D -- 是 --> E["长度+1<br/>重新生成食物"]
    D -- 否 --> F["移动整条蛇"]
    E --> G["重绘 / 更新长度速度"]
    F --> G
    G --> B
```

- 蛇身用 `st01`…`stNN` 命名的 `shape` 控件表示，`number` 是当前长度，移动时把后一节的位置赋给前一节。
- 方向用一组布尔量 `U/R/L/D`（P1）和 `UB/RB/LB/DB`（P2）记录，KeyPress 里做“不能 180° 掉头”的判断。
- 食物是随机生成的方块，吃到后 `number+1`，并在棋盘上重新随机。

## 打包

| 方式 | 说明 | 产物 |
| --- | --- | --- |
| 已打包 | 7-Zip 自解压 + VFP 6 运行时 | `Snake_Game-1.0.0.exe`（约 5 MB） |
| 仓库内 exe | `packaged\my game.exe` + 运行时 DLL | 直接运行 |
| 重新编译 | VFP 6/9 里 `BUILD EXE` | 新的 `my game.exe` |

## 文档

| 文档 | 内容 |
| --- | --- |
| [docs/getting-started.md](docs/getting-started.md) | 运行、重新编译、目录结构 |
| [docs/architecture.md](docs/architecture.md) | 表单、Timer、蛇身数据、模式 |
| [docs/usage.md](docs/usage.md) | 操作、模式、计分 |
| [docs/troubleshooting.md](docs/troubleshooting.md) | 常见报错与排查 |
| [docs/changes.md](docs/changes.md) | 2026 年相对原版的改动 |

## 说明

- 原项目写于高三，VFP 6.0 工程；源码里保留了原来的表单和 `mainc.prg`，只把入口里的绝对路径改成了可移植写法。
- 打包物是 VFP 6 编译的 `my game.exe`，需要 `VFP6R*.DLL`；Release 包已经带齐。
- 老 VFP 程序在高 DPI 下会被系统缩放，窗口可能略糊，属于正常现象。

<details>
<summary>English</summary>

A classic Snake game written in Visual FoxPro 6.0: a 542×588 form with a timer-driven snake, 1P/2P modes, rainbow colors and wrap-around walls. The repo ships the VFP 6 sources and a prebuilt `my game.exe`; the release bundles the VFP 6 runtime in a self-extracting Windows exe.

</details>