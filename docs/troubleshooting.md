# 常见问题

## 双击 exe 一闪而过

`my game.exe` 需要 VFP 6 运行时，确认同目录有：

- `VFP6R.DLL`
- `VFP6RCHS.DLL`（中文资源）
- `VFP6RENU.DLL`（英文资源）

Release 包已经带齐；仓库里的 `packaged` 目录只有 exe，DLL 需要从 Release 取。

## 提示「找不到 Microsoft Visual FoxPro 支持库」

同上，缺 `VFP6R.DLL`。把它放到 exe 同目录即可。

## 窗口关不掉 / 没有关闭按钮

原版 `mainc.prg` 里 `_screen.visible=.f.`，VFP 主窗口被隐藏，但表单是 in-screen 的，外层窗口仍存在。随包的 `Snake_Launcher.exe` 提供托盘图标和 `Ctrl+Alt+Q` 退出，用它启动即可。

## 游戏没反应 / 按键无效

- 先用鼠标点一下 `Start`，或直接按方向键（表单需要获得焦点）。
- 如果勾了 `1P/2P`，P1 用方向键、P2 用 WASD，两套键互不影响。
- 用远程桌面时，部分按键会被宿主吞掉，改成本机试。

## 高 DPI 下画面模糊 / 窗口过大

VFP 6 不是 DPI 感知程序，Windows 会整体缩放。可以在 exe 属性 → 兼容性 → 更改高 DPI 设置 → 选「系统（增强）」，或把系统缩放调到 100%。

## 重新编译时提示找不到 `暴食2.scx`

原 `.pjx` 里存的是作者机器上的绝对路径（`C:\Users\Administrator\Desktop\...`）。按 `docs/getting-started.md` 新建一个工程，把 `mainc.prg` 和 `暴食2.scx` 重新加进去即可。

## 源码里的中文注释乱码

`mainc.prg` / `.scx` 是 GBK（VFP 6 的 ANSI 编码），用 UTF-8 编辑器打开会乱码；用 VFP 或 GBK 编码的编辑器打开就正常。