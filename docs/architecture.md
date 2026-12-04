# 原理与结构

## 一句话

一个表单 + 一个 Timer：Timer 每 200ms 推进一格，蛇身用一串 `shape` 控件表示，移动就是把每节的位置传给前一节。

## 文件分工

| 文件 | 作用 |
| --- | --- |
| `mainc.prg` | 入口：隐藏 VFP 主窗口、设置默认目录、`DO FORM 暴食2.scx`、`READ EVENTS` |
| `暴食2.scx` / `.SCT` | 主表单：棋盘、按钮、模式开关、全部游戏逻辑 |
| `暴食2.fpt` | 表单的 memo（方法代码） |
| `My Game.pjx` | 原 VFP 6 工程文件 |

## 表单里的对象

| 对象 | 类型 | 作用 |
| --- | --- | --- |
| `Form1` | form | 542 × 588，键盘事件、Init、Click |
| `Timer1` | timer | 游戏主循环（默认 200ms） |
| `Timer2` | timer | 第二速度/计时用（`R` 键切换） |
| `st01`…`stNN` | shape | 蛇身每一节，按长度动态创建 |
| `Shape1` | shape | 食物 |
| `Start` / `END` / `RE` | commandbutton | 开始 / 结束 / 重开 |
| `1P/2P` / `彩虹模式` / `圈头模式` | checkbox | 模式开关 |
| `长度` / `速度` ×2 | label | P1/P2 状态 |

## 状态

`Form1.Init` 里定义：

```foxpro
number=4, numberb=4        && 两条蛇的初始长度
U/R/L/D                    && P1 的方向布尔量
UB/RB/LB/DB                && P2 的方向
boom / boomb               && 死亡标记
player=1                   && 当前玩家
START / END / WS           && 运行状态、圈头模式
```

方向不是存“dx/dy”，而是四个互斥的布尔量；按下反方向时先判断“是否与当前方向相反”，是就忽略，避免 180° 掉头。

## 游戏循环（Timer1）

```mermaid
flowchart TD
    A["Timer1.Timer"] --> B{"START?"}
    B -- 否 --> Z["返回"]
    B -- 是 --> C["按方向算新蛇头坐标"]
    C --> D{"撞墙/撞自己?"}
    D -- 是 --> E["boom=.T. 结束"]
    D -- 否 --> F["蛇身逐节前移"]
    F --> G{"吃到食物?"}
    G -- 是 --> H["number+1, 重新生成食物"]
    G -- 否 --> I["重绘长度/速度"]
    H --> I
    I --> A
```

## 蛇身怎么移动

- 蛇身是 `st01`…`stNN` 的 `shape`，`st01` 是头。
- 每次 Timer：先算新头坐标，再把 `st{i}` 的 `Top/Left` 赋给 `st{i+1}`（从尾往头倒序），最后设置新头。
- 吃到食物时 `number+1`，`AddObject` 一节新的 `shape`。

## 模式实现

- **圈头模式**：撞墙判断里，如果 `WS = .T.` 就把坐标回绕到对面，而不是判负。
- **彩虹模式**：每帧改变 `BackColor`（RGB 递增/循环）。
- **1P/2P**：勾选后 Timer 同时处理两组方向布尔量和两条长度。

## 为什么是 `.scx` 而不是文本代码

VFP 的表单把界面和方法都存进 `.scx`（表）+ `.SCT`（memo），所以逻辑不在 `.prg` 里。要读代码，用 VFP 打开表单 → 右键「代码」，或在 VFP 里 `MODIFY FORM 暴食2.scx`。