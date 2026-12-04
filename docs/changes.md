# 相对原版的改动

原项目是高三时写的 VFP 6 工程，目录里是 `My Game.pjx`、`暴食2.scx`、`my game.exe` 和三个 VFP 6 运行时 DLL。2026 年为「能直接玩、能对外介绍」做了这些整理。

## 修改

| 问题 | 处理 |
| --- | --- |
| `mainc.prg` 里 `DO FORM c:\users\administrator\desktop\vvvvvvvv\暴食2.scx` 写死绝对路径 | 改成 `justpath(sys(16))` 自动取程序目录，再 `DO FORM 暴食2.scx` |
| 仓库没有说明、没有截图 | 补 README 与 `docs/`，加 `images/hero.png` |
| 只有 exe，没有可复现步骤 | 补 `docs/getting-started.md`，写明 VFP 6/9 的 BUILD EXE 步骤 |
| 双击 exe 后窗口关不掉 | 随包 `Snake_Launcher.exe`：托盘图标 + `Ctrl+Alt+Q` 退出 |

## 新增

| 文件 | 用途 |
| --- | --- |
| `src/mainc.prg` | 可移植的入口（替代原来的绝对路径版本） |
| `packaged/my game.exe` | 原 VFP 6 编译产物，原样保留 |
| `images/` | 截图 |
| `docs/` | 本套文档 |
| `scripts/run.ps1` / `scripts/package.ps1` | 运行 / 打 SFX 包 |

## 没有改的部分

- 游戏逻辑、界面、模式、数值全部保持原样。
- `.scx` 里的绝对路径没有强行改写（VFP 表单里的路径主要在工程文件，运行时用 `mainc.prg` 的默认目录即可）。
- VFP 6 运行时 DLL 不提交进仓库（微软再分发组件），只放在 Release 包里。