# 快速开始

## 环境

| 用途 | 要求 |
| --- | --- |
| 直接玩 | Windows 10 / 11，无需安装 VFP（Release 包自带运行时） |
| 运行仓库里的 exe | `my game.exe` + `VFP6R.DLL`、`VFP6RCHS.DLL`、`VFP6RENU.DLL` |
| 重新编译 | Visual FoxPro 6.0 或 9.0 |

## 直接玩

1. 下载 [Release](https://github.com/1053278842/VFP_Snake_Game/releases) 里的 `Snake_Game-1.0.0.exe`
2. 双击，选一个空文件夹解压
3. 解压完成后自动运行 `Snake_Launcher.exe`，它再启动 `my game.exe`

## 用仓库里的 exe

`packaged\my game.exe` 是 VFP 6 编译产物，必须和三个运行时 DLL 同目录：

```
packaged\
├── my game.exe
├── VFP6R.DLL
├── VFP6RCHS.DLL
└── VFP6RENU.DLL
```

这三个 DLL 在 Release 包里，仓库不重复提交。

## 从源码运行

1. 用 VFP 6（或 VFP 9）打开 `src\My Game.pjx`
2. 如果提示路径不存在，把 `src` 目录设为默认目录，重新添加 `mainc.prg` 和 `暴食2.scx`
3. 运行 `mainc.prg`

`mainc.prg` 会自动把默认目录切到脚本所在目录，再 `DO FORM 暴食2.scx`，所以整个文件夹可以随便移动。

## 重新编译 EXE

在 VFP 里新建工程，把 `mainc.prg` 和 `暴食2.scx` 加进去，主程序设为 `mainc.prg`，然后：

```foxpro
SET DEFAULT TO ("src 目录")
BUILD PROJECT build.pjx FROM mainc.prg, 暴食2.scx
BUILD EXE "my game.exe" FROM build.pjx
```

编译出的 exe 仍需和 `VFP6R*.DLL` 放在一起。

## 目录结构

```
VFP_Snake_Game/
├── src/
│   ├── mainc.prg        # 入口：设置目录 → DO FORM
│   ├── 暴食2.scx/.SCT    # 主表单（全部游戏逻辑）
│   ├── 暴食2.fpt
│   ├── My Game.pjx/.PJT # 原 VFP 6 工程
├── packaged/
│   └── my game.exe      # VFP 6 编译产物
├── images/              # 截图
├── docs/                # 文档
├── scripts/             # 运行 / 打包脚本
└── README.md
```