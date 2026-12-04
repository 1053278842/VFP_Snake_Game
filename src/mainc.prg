close all
* 不显示 VFP 主窗口
_screen.visible=.f.
set talk off
set century on
set date to ymd
set mark to "-"
* 可移植：默认目录切到程序所在目录
local cDir
cDir = justpath(sys(16))
if empty(cDir)
  cDir = curdir()
endif
set default to (cDir)
do form 暴食2.scx
read events
set talk on
set century off
set date to american
set mark to "/"
close all
quit